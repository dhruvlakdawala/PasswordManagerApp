# Password Manager App Documentation

## Overview
The Password Manager is a secure iOS application built with SwiftUI that allows users to store, manage, and encrypt their account credentials. The app features a clean, modern interface with robust security measures including encryption and biometric authentication.

## Table of Contents
1. [Features](#features)
2. [System Requirements](#system-requirements)
3. [Installation & Setup](#installation--setup)
4. [Building the Application](#building-the-application)
5. [Running the Application](#running-the-application)
6. [User Guide](#user-guide)

## Features
- **Secure Password Storage**: All passwords are encrypted using AES-256-GCM encryption
- **Modern UI**: Clean, intuitive interface with custom fonts and styling
- **Core Data Integration**: Persistent storage with automatic data management

## System Requirements
- **iOS Version**: iOS 14.0 or later
- **Device**: iPhone or iPad
- **Development**: Xcode 12.0 or later
- **Swift Version**: Swift 5.3 or later

## Installation & Setup

### Prerequisites
1. **Xcode**: Download and install the latest version from the App Store
2. **Apple Developer Account**: Required for device testing and App Store distribution
3. **iOS Simulator**: Included with Xcode installation

### Project Setup
1. **Clone/Download**: Get the project files from your source repository
2. **Open Project**: Launch Xcode and open `PasswordManager.xcodeproj`
3. **Team Selection**: In Xcode, select your development team in project settings
4. **Bundle Identifier**: Ensure the bundle identifier is unique for your app

## Building the Application

### Step 1: Configure Project Settings
1. Open `PasswordManager.xcodeproj` in Xcode
2. Select the project in the navigator
3. Choose your target device/simulator
4. Verify the following settings:
   - **Deployment Target**: iOS 14.0 or later
   - **Swift Language Version**: Swift 5.3
   - **Development Team**: Your Apple Developer account

### Step 2: Build Configuration
1. **Clean Build** (if needed):
   - Go to `Product` → `Clean Build Folder`
   - Or press `Cmd + Shift + K`

2. **Build the Project**:
   - Press `Cmd + B` to build
   - Or go to `Product` → `Build`

## Running the Application

### Option 1: iOS Simulator
1. **Select Simulator**: Choose an iOS simulator from the device menu
2. **Run App**: Press `Cmd + R` or click the play button
3. **First Launch**: The app will initialize Core Data and encryption keys

### Option 2: Physical Device
1. **Connect Device**: Connect your iPhone/iPad via USB
2. **Trust Computer**: On your device, trust the computer if prompted
3. **Select Device**: Choose your device from the device menu in Xcode
4. **Run App**: Press `Cmd + R` to build and run

### Option 3: TestFlight (Distribution)
1. **Archive Build**: `Product` → `Archive`
2. **Upload to App Store Connect**: Follow the distribution wizard
3. **TestFlight Testing**: Invite testers through TestFlight

## User Guide

### Getting Started

#### First Launch
1. **App Launch**: Open the Password Manager app
2. **Initial Setup**: The app automatically creates encryption keys


#### Main Interface
The app features a clean, card-based interface:
- **Navigation Title**: "Password Manager" (left-aligned)
- **Empty State**: Helpful message when no passwords exist
- **Add Button**: Floating action button (+) to add new accounts
- **Password Cards**: Each stored account appears as a card

### Adding New Passwords

#### Step-by-Step Process
1. **Tap Add Button**: Press the blue (+) button in the bottom-right corner
2. **Fill Account Details**:
   - **Account Name**: Enter the service name (e.g., "Gmail", "Facebook")
   - **Username/Email**: Enter your login email or username
   - **Password**: Enter your password (minimum 6 characters)
3. **Validation**: The app validates all fields in real-time
4. **Save**: Tap "Add New Account" button
5. **Confirmation**: The account appears in your password list

#### Field Requirements
- **Account Name**: Required, cannot be empty
- **Username/Email**: Required, cannot be empty
- **Password**: Required, minimum 6 characters

### Managing Existing Passwords

#### Viewing Password Details
1. **Tap Password Card**: Select any password from the main list
2. **View Details**: See account type, username, and masked password

#### Editing Passwords
1. **Open Details**: Tap on a password card
2. **Edit Button**: Press the "Edit" button
3. **Modify Fields**: Update any account information
4. **Save Changes**: Tap "Update Account"
5. **Validation**: All fields are validated before saving

#### Deleting Passwords
1. **Open Details**: Tap on a password card
2. **Delete Button**: Press the red "Delete" button
3. **Confirmation**: Confirm deletion in the alert dialog
4. **Permanent Removal**: Password is permanently deleted

## Conclusion

The Password Manager app provides a secure, user-friendly solution for managing account credentials. With its modern interface, robust security features, and intuitive design, users can confidently store and manage their passwords while maintaining the highest standards of data protection.

For additional support or feature requests, please refer to the development team or consult the project documentation.
