abstract class AppStrings {
  // App General
  static const String appName = 'Evently';
  static const String welcomeBack = 'Welcome Back ✨';
  static const String user = 'User';
  static const String en = 'EN';
  static const String ar = 'AR';
  static const String english = 'English';
  static const String arabic = 'العربية';
  static const String route = 'ROUTE';
  static const String or = 'OR';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String getStarted = 'Get Started';

  // Navigation / Tabs
  static const String home = 'Home';
  static const String favorite = 'Favorite';
  static const String profile = 'Profile';

  // Onboarding
  static const String onboardingTitle1 = 'Find Events That Inspire You';
  static const String onboardingDesc1 =
      "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.";

  static const String onboardingTitle2 = 'Effortless Event Planning';
  static const String onboardingDesc2 =
      "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we've got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.";

  static const String onboardingTitle3 = 'Connect with Friends & Share Moments';
  static const String onboardingDesc3 =
      'Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.';

  // Categories
  static const String sports = 'Sports';
  static const String bookClub = 'Book Club';
  static const String birthday = 'Birthday';
  static const String meeting = 'Meeting';
  static const String exhibition = 'Exhibition';

  // Sign In / Sign Up / Forgot Password
  static const String loginToAccount = 'Login to your account';
  static const String createAccount = 'Create your account';
  static const String enterName = 'Enter your name';
  static const String enterEmail = 'Enter your email';
  static const String enterPassword = 'Enter your password';
  static const String confirmPasswordHint = 'confirm your password';
  static const String forgetPasswordQuestion = 'Forget Password? ';
  static const String login = 'Login';
  static const String signUp = 'Sign up';
  static const String signup = 'Signup';
  static const String dontHaveAccount = 'Don’t have an account ? ';
  static const String alreadyHaveAccount = 'Already have an account ? ';
  static const String loginWithGoogle = 'Login with Google';
  static const String signUpWithGoogle = 'Sign up with Google';
  static const String forgetPassword = 'Forget Password';
  static const String resetPassword = 'Reset Password';

  // Validation Messages
  static const String nameRequired = 'Name is required';
  static const String emailRequired = 'Email is required';
  static const String invalidEmailFormat = 'Invalid email format';
  static const String passwordRequired = 'Password is required';
  static const String passwordValidationMsg =
      'Password must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, one digit, and one special character.';
  static const String passwordsDoNotMatch = 'Passwords do not match';

  // Event Forms & Actions
  static const String addEvent = 'Add Event';
  static const String editEvent = 'Edit event';
  static const String eventDetails = 'Event details';
  static const String title = 'Title';
  static const String titleRequired = 'Title is required';
  static const String eventTitleHint = 'Event Title';
  static const String description = 'Description';
  static const String descriptionRequired = 'Description is required';
  static const String eventDescriptionHint = 'Event Description....';
  static const String eventDate = 'Event Date';
  static const String chooseDate = 'Choose date';
  static const String eventTime = 'Event Time';
  static const String chooseTime = 'Choose time';
  static const String updateEvent = 'Update event';
  static const String deleteEvent = 'Delete Event';
  static const String deleteEventConfirmation =
      'Are you sure you want to delete this event?';
  static const String searchForEvent = 'Search for event';
  static const String noEventsYet = 'No Events Yet';

  // Warnings, Errors & Success Notifications
  static const String pleaseSelectDateAndTime =
      'Please select event date and time';
  static const String eventAddedSuccess = 'Event added successfully';
  static const String failedToAddEvent = 'Failed to add event';
  static const String eventUpdatedSuccess = 'Event updated successfully';
  static const String failedToUpdateEvent = 'Failed to update event';
  static const String eventDeletedSuccess = 'Event deleted successfully';
  static const String failedToDeleteEvent = 'Failed to delete event';

  // Firebase Auth Error / Status Messages
  static const String noUserFoundEmail = 'No user found for that email.';
  static const String wrongPasswordProvided =
      'Wrong password provided for that user.';
  static const String errorOccurredSigningIn =
      'An error occurred while signing in.';
  static const String passwordTooWeak = 'The password provided is too weak.';
  static const String accountAlreadyExistsEmail =
      'The account already exists for that email.';
  static const String errorOccurredSigningUp =
      'An error occurred while signing up.';
  static const String failedRetrieveGoogleToken =
      'Failed to retrieve Google authentication token.';
  static const String googleSignInFailed =
      'Google sign-in failed. Please try again.';
  static const String accountExistsDifferentCredential =
      'An account already exists with this email using a different sign-in method.';
  static const String errorOccurredSigningInGoogle =
      'An error occurred while signing in with Google.';
  static const String errorOccurredSigningOut =
      'An error occurred while signing out.';

  // Profile View
  static const String darkMode = 'Dark mode';
  static const String language = 'Language';
  static const String logout = 'Logout';
  static const String selectLanguage = 'Select Language';
}
