import re
import os
import argparse

def split_sv_classes(input_file_path, output_dir=".", file_extension=".sv"):
    """
    Splits a SystemVerilog file containing multiple class definitions into
    separate files, one per top-level class. Each new file is named after the class.

    Args:
        input_file_path (str): Path to the input SystemVerilog file.
        output_dir (str): Directory where the split files will be saved.
                          Defaults to the current directory.
        file_extension (str): The extension for the output files (e.g., '.sv', '.svh').
                              Defaults to '.sv'.
    """

    # Regex to find the start of a class declaration and capture its name.
    # It accounts for optional leading whitespace and optional 'pure virtual' or 'virtual' keywords.
    # The (\w+) captures the class name.
    class_start_pattern = re.compile(
        r"^\s*(?:pure\s+virtual\s+|virtual\s+)?class\s+(\w+)\b",
        re.IGNORECASE # SystemVerilog keywords are case-insensitive
    )

    # Regex to find the end of a class block.
    # Accounts for leading whitespace and the 'endclass' keyword.
    endclass_pattern = re.compile(
        r"^\s*endclass\b",
        re.IGNORECASE # SystemVerilog keywords are case-insensitive
    )

    current_class_file = None  # File handle for the currently open output file
    class_name = None          # Name of the current top-level class being processed
    class_level = 0            # Counter for nested class definitions.
                               # 0: Outside any class
                               # 1: Inside a top-level class
                               # >1: Inside a nested class

    # Create the output directory if it doesn't exist
    if not os.path.exists(output_dir):
        os.makedirs(output_dir)
        print(f"Created output directory: {output_dir}")

    try:
        with open(input_file_path, 'r', encoding='utf-8') as infile:
            print(f"Processing '{input_file_path}'...")
            for line_num, line in enumerate(infile, 1):
                match_class_start = class_start_pattern.match(line)
                match_endclass = endclass_pattern.match(line)

                # --- Step 1: Handle a new class declaration ---
                # This must happen BEFORE writing the line if it's a new class.
                if match_class_start:
                    class_level += 1
                    if class_level == 1: # This is the start of a new top-level class
                        class_name = match_class_start.group(1)
                        output_filepath = os.path.join(output_dir, f"{class_name}{file_extension}")
                        try:
                            # Close any previously open file if state is inconsistent (e.g., missing endclass)
                            if current_class_file:
                                current_class_file.close()
                                print(f"Warning: Previous class file was not properly closed. Forcing close before opening '{class_name}' at line {line_num}.")
                            current_class_file = open(output_filepath, 'w', encoding='utf-8')
                            print(f"  Starting new file: {output_filepath}")
                        except IOError as e:
                            print(f"Error opening output file '{output_filepath}': {e}")
                            current_class_file = None  # Prevent writing to a bad file handle
                            class_level = 0            # Reset state if file creation failed
                            continue                   # Skip further processing for this line

                # --- Step 2: Write the current line if we are inside any class block ---
                # This is placed AFTER the class declaration check, ensuring the 'class' line itself is written
                # and before the 'endclass' check, ensuring the 'endclass' line is also written.
                if class_level > 0 and current_class_file:
                    current_class_file.write(line)

                # --- Step 3: Handle an 'endclass' keyword ---
                # This must happen AFTER the line has been potentially written.
                if match_endclass:
                    if class_level > 0: # Ensure there's an open class to end
                        class_level -= 1
                        # If class_level becomes 0, it means the outermost class has ended.
                        if class_level == 0 and current_class_file:
                            print(f"  Closing file for '{class_name}'")
                            current_class_file.close()
                            current_class_file = None # Reset file handle
                            class_name = None         # Reset class name
                    else:
                        print(f"Warning: Unmatched 'endclass' found at line {line_num} (no active class block). Ignoring.")

                # Lines that are not part of any class (class_level == 0 and not a new class start)
                # are simply ignored and not written to any output file.

        # Final check: if a file was still open at the end of the input file
        if current_class_file:
            print(f"Warning: End of file reached, but class '{class_name}' was not closed with 'endclass'. Closing file.")
            current_class_file.close()

    except FileNotFoundError:
        print(f"Error: Input file '{input_file_path}' not found.")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")

    print("Splitting complete.")

def main():
    parser = argparse.ArgumentParser(
        description="Split a SystemVerilog file with multiple class definitions into separate files.",
        formatter_class=argparse.RawTextHelpFormatter
    )
    parser.add_argument("input_file", help="Path to the input SystemVerilog file (e.g., my_designs.sv).")
    parser.add_argument("-o", "--output_dir", default=".",
                        help="Directory to save the split class files. Defaults to current directory.")
    parser.add_argument("-e", "--extension", default=".sv",
                        help="File extension for the output files (e.g., .sv, .svh). Defaults to '.sv'.")
    
    args = parser.parse_args()

    # Ensure output directory is treated as relative to CWD if not absolute
    if not os.path.isabs(args.output_dir):
        args.output_dir = os.path.join(os.getcwd(), args.output_dir)

    split_sv_classes(args.input_file, args.output_dir, args.extension)

if __name__ == "__main__":
    main()
