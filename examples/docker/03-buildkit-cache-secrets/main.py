import hashlib
import os


def main():
    build_proof = os.environ.get("BUILD_PROOF", "not-set")
    print("hello from buildkit demo")
    print(f"BUILD_PROOF={build_proof}")
    # Si el secreto se horneara en la imagen, podrías leerlo aquí. No debería existir.
    print(f"secret file exists? {os.path.exists('/run/secrets/token')}")


if __name__ == "__main__":
    main()

