import sys
import os
import subprocess

# --- Configuration ---
# List of packages to install
PACKAGES_TO_INSTALL = ["flask", "flask_cors", "google-generativeai"]

def is_in_virtual_env():
    """
    Checks if the script is running inside a virtual environment.
    This is the most reliable way to check, as it's recommended by Python's own venv documentation.
    """
    return sys.prefix != sys.base_prefix

def provide_venv_instructions():
    """
    Prints clear, OS-specific instructions for creating and activating a virtual environment
    and then exits the script.
    """
    print("=" * 70)
    print("❌ ACTION REQUIRED: This script is not running in a virtual environment.")
    print("=" * 70)
    print("\nTo protect your system's Python installation, you must use a")
    print("virtual environment to install packages. It's a safe, isolated space.")
    
    # Detect OS to provide the correct activation command
    is_windows = (os.name == 'nt')
    
    print("\nPlease follow these 3 steps in your terminal:")
    print("-" * 40)
    
    # Step 1: Create the virtual environment
    print("\n1. Create a virtual environment (you only need to do this once):")
    print("   (We'll call it 'venv', which is a standard name)")
    print("\n   python3 -m venv venv")
    print("   (If 'python3' doesn't work, try 'python')")

    # Step 2: Activate the virtual environment
    print("\n2. Activate the environment:")
    if is_windows:
        print("   On Windows (CMD/PowerShell):")
        print("   > .\\venv\\Scripts\\activate")
    else:
        print("   On macOS or Linux:")
        print("   $ source venv/bin/activate")
    
    print("\n   (Your terminal prompt should now start with '(venv)'.)")
    
    # Step 3: Rerun the script
    print("\n3. Run this installation script again:")
    print(f"   python {os.path.basename(__file__)}")
    print("-" * 40)
    
    # Exit the script so the user can perform these actions
    sys.exit(1)

def install_packages():
    """
    Installs the packages listed in PACKAGES_TO_INSTALL using the
    active virtual environment's pip.
    """
    # This guarantees we use the python/pip from the virtual environment
    python_executable = sys.executable
    
    print("\n✅ Virtual environment detected. Starting installation...")
    print(f"   Packages to install: {', '.join(PACKAGES_TO_INSTALL)}")
    print(f"   Using interpreter: {python_executable}\n")

    try:
        # Use 'python -m pip' to ensure we use the right pip
        command = [python_executable, "-m", "pip", "install"] + PACKAGES_TO_INSTALL
        
        # Run the command and capture output
        result = subprocess.run(
            command, 
            check=True, 
            capture_output=True, 
            text=True,
            encoding='utf-8' # Explicitly set encoding
        )
        
        print(result.stdout)
        print("\n" + "="*70)
        print("✅ SUCCESS: All packages were installed successfully!")
        print("="*70)

    except subprocess.CalledProcessError as e:
        print("="*70)
        print("❌ ERROR: The installation failed.")
        print("="*70)
        print("\nPip returned an error. Please review the output below.")
        print("This could be a network issue or a problem with a specific package.")
        print("\n--- PIP ERROR LOG ---")
        print(e.stderr)
        sys.exit(1)
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        sys.exit(1)

def main():
    """
    The main function to run the installer.
    """
    # Clear screen for better readability
    os.system('cls' if os.name == 'nt' else 'clear')
    
    print("--- Python Project Dependency Installer ---")

    if not is_in_virtual_env():
        provide_venv_instructions()
    else:
        install_packages()

if __name__ == "__main__":
    main()
