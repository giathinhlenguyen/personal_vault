#!/usr/bin/env python3

import os
import pathlib
import subprocess
import argparse
import re

from lib.Logger import Logger 

parser = argparse.ArgumentParser(
    prog='{name}'.format(name=pathlib.Path(os.path.basename(__file__)).stem),
    description='What the program does'
    )
parser.add_argument("pos_args", nargs="*", help="Positional arguments")
parser.add_argument("-l", "--log", action="store_true", help="test this arg")
cmdargs = parser.parse_args()

log = Logger(filename=f"{parser.prog}.log", log2file=cmdargs.log, level="debug")

def run_cmd(cmd):
  log.info(f'Running: {cmd}')
  proc = subprocess.Popen(f'{cmd}', shell=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
  proc.wait()
  out = proc.communicate()[0].decode('utf-8')
  err = proc.communicate()[1].decode('utf-8')
  for line in out.splitlines():
    log.info(line)
  return out, err

def main():
  env = os.environ.copy()

# ------------- main -------------

if __name__ == '__main__':
  main()

