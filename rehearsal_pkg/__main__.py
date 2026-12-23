import argparse
import sys

from cryptography import __version__ as crypto_version

from . import __version__


def main(argv=None):
    p = argparse.ArgumentParser(prog="rehearsal", description="Placeholder CLI for a release-pipeline rehearsal.")
    p.add_argument("--version", action="version", version=f"rehearsal {__version__} (cryptography {crypto_version})")
    p.parse_args(argv)
    print("Nothing to do: this package only exists to rehearse a release.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
