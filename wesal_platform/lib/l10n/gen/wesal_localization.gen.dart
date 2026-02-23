import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'wesal_localization_ar.gen.dart';
import 'wesal_localization_en.gen.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of WesalLocalization
/// returned by `WesalLocalization.of(context)`.
///
/// Applications need to include `WesalLocalization.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/wesal_localization.gen.dart';
///
/// return MaterialApp(
///   localizationsDelegates: WesalLocalization.localizationsDelegates,
///   supportedLocales: WesalLocalization.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the WesalLocalization.supportedLocales
/// property.
abstract class WesalLocalization {
  WesalLocalization(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static WesalLocalization of(BuildContext context) {
    return Localizations.of<WesalLocalization>(context, WesalLocalization)!;
  }

  static const LocalizationsDelegate<WesalLocalization> delegate =
      _WesalLocalizationDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @wesal_title.
  ///
  /// In en, this message translates to:
  /// **'Wedd'**
  String get wesal_title;

  /// No description provided for @social_safety_note.
  ///
  /// In en, this message translates to:
  /// **'Your social accounts are safe — we don’t post anything.'**
  String get social_safety_note;

  /// No description provided for @continue_google.
  ///
  /// In en, this message translates to:
  /// **'Continue With Google'**
  String get continue_google;

  /// No description provided for @continue_apple.
  ///
  /// In en, this message translates to:
  /// **'Continue With Apple'**
  String get continue_apple;

  /// No description provided for @signup_agreement.
  ///
  /// In en, this message translates to:
  /// **'By signing up, you agree to our'**
  String get signup_agreement;

  /// No description provided for @terms_of_service.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get terms_of_service;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy_policy;

  /// No description provided for @and_word.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and_word;

  /// No description provided for @show_less.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get show_less;

  /// No description provided for @show_more.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get show_more;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @add_your_images.
  ///
  /// In en, this message translates to:
  /// **'Add your images'**
  String get add_your_images;

  /// No description provided for @skip_for_now.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skip_for_now;

  /// No description provided for @continue_text.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_text;

  /// No description provided for @university_college.
  ///
  /// In en, this message translates to:
  /// **'University/College'**
  String get university_college;

  /// No description provided for @college_name.
  ///
  /// In en, this message translates to:
  /// **'Enter your university/college name'**
  String get college_name;

  /// No description provided for @job_title.
  ///
  /// In en, this message translates to:
  /// **'Job Title'**
  String get job_title;

  /// No description provided for @enter_your_job_title.
  ///
  /// In en, this message translates to:
  /// **'Enter your job title'**
  String get enter_your_job_title;

  /// No description provided for @what_is_your_gender_identity.
  ///
  /// In en, this message translates to:
  /// **'What is your gender identity?'**
  String get what_is_your_gender_identity;

  /// No description provided for @please_tell_us_your_name.
  ///
  /// In en, this message translates to:
  /// **'Please tell us your name?'**
  String get please_tell_us_your_name;

  /// No description provided for @enter_your_name.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enter_your_name;

  /// No description provided for @what_is_your_date_of_birth.
  ///
  /// In en, this message translates to:
  /// **'What is your date of birth?'**
  String get what_is_your_date_of_birth;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @height_cm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get height_cm;

  /// No description provided for @cm.
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get cm;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @weight_kg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weight_kg;

  /// No description provided for @kg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get kg;

  /// No description provided for @smoking.
  ///
  /// In en, this message translates to:
  /// **'Smoking'**
  String get smoking;

  /// No description provided for @about_me.
  ///
  /// In en, this message translates to:
  /// **'About Me'**
  String get about_me;

  /// No description provided for @hobbies_and_interests.
  ///
  /// In en, this message translates to:
  /// **'Hobbies and Interests'**
  String get hobbies_and_interests;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Label for the name input field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Label for the date of birth picker
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get date_of_birth;

  /// Label for the gender dropdown
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// Submit button text
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// Validation message when no gender is selected
  ///
  /// In en, this message translates to:
  /// **'Please select a gender'**
  String get please_select_gender;

  /// No description provided for @my_photos.
  ///
  /// In en, this message translates to:
  /// **'My Photos'**
  String get my_photos;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @job.
  ///
  /// In en, this message translates to:
  /// **'Job'**
  String get job;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get education;

  /// Logout button text
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @compatibility_assessment.
  ///
  /// In en, this message translates to:
  /// **'Compatibility Assessment'**
  String get compatibility_assessment;

  /// No description provided for @family_introduction.
  ///
  /// In en, this message translates to:
  /// **'Family Introduction'**
  String get family_introduction;

  /// No description provided for @marriage_preparation.
  ///
  /// In en, this message translates to:
  /// **'Marriage Preparation'**
  String get marriage_preparation;

  /// No description provided for @islamic_marriage_guidance.
  ///
  /// In en, this message translates to:
  /// **'Islamic Marriage Guidance'**
  String get islamic_marriage_guidance;

  /// No description provided for @serious_marriage_focus.
  ///
  /// In en, this message translates to:
  /// **'Serious Marriage Focus'**
  String get serious_marriage_focus;

  /// No description provided for @cultural_compatibility.
  ///
  /// In en, this message translates to:
  /// **'Cultural Compatibility'**
  String get cultural_compatibility;

  /// No description provided for @marriage_timeline.
  ///
  /// In en, this message translates to:
  /// **'Marriage Timeline'**
  String get marriage_timeline;

  /// No description provided for @serious_intent_verified.
  ///
  /// In en, this message translates to:
  /// **'Serious Intent Verified'**
  String get serious_intent_verified;

  /// No description provided for @marriage_intent_statement.
  ///
  /// In en, this message translates to:
  /// **'Marriage Intent Statement'**
  String get marriage_intent_statement;

  /// No description provided for @declare_marriage_intent.
  ///
  /// In en, this message translates to:
  /// **'Declare Your Marriage Intent'**
  String get declare_marriage_intent;

  /// No description provided for @marriage_preparation_resources.
  ///
  /// In en, this message translates to:
  /// **'Marriage Preparation Resources'**
  String get marriage_preparation_resources;

  /// No description provided for @islamic_marriage_guidance_resources.
  ///
  /// In en, this message translates to:
  /// **'Islamic Marriage Guidance'**
  String get islamic_marriage_guidance_resources;

  /// No description provided for @conversation_starters.
  ///
  /// In en, this message translates to:
  /// **'Marriage-Focused Conversation Starters'**
  String get conversation_starters;

  /// No description provided for @structured_communication.
  ///
  /// In en, this message translates to:
  /// **'Structured Communication'**
  String get structured_communication;

  /// No description provided for @family_background.
  ///
  /// In en, this message translates to:
  /// **'Family Background'**
  String get family_background;

  /// No description provided for @marriage_education.
  ///
  /// In en, this message translates to:
  /// **'Marriage Education'**
  String get marriage_education;

  /// No description provided for @compatibility_score.
  ///
  /// In en, this message translates to:
  /// **'Compatibility Score'**
  String get compatibility_score;

  /// No description provided for @islamic_values.
  ///
  /// In en, this message translates to:
  /// **'Islamic Values'**
  String get islamic_values;

  /// No description provided for @marriage_goals.
  ///
  /// In en, this message translates to:
  /// **'Marriage Goals'**
  String get marriage_goals;

  /// No description provided for @family_values.
  ///
  /// In en, this message translates to:
  /// **'Family Values'**
  String get family_values;

  /// No description provided for @marriage_planning.
  ///
  /// In en, this message translates to:
  /// **'Marriage Planning'**
  String get marriage_planning;

  /// No description provided for @serious_intentions.
  ///
  /// In en, this message translates to:
  /// **'Serious Intentions'**
  String get serious_intentions;

  /// No description provided for @marriage_focused.
  ///
  /// In en, this message translates to:
  /// **'Marriage Focused'**
  String get marriage_focused;

  /// No description provided for @not_dating_app.
  ///
  /// In en, this message translates to:
  /// **'Not a Dating App'**
  String get not_dating_app;

  /// No description provided for @app_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Islamic Marriage Preparation Platform'**
  String get app_subtitle;

  /// No description provided for @welcome_message.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Wesal - Where serious marriage connections begin'**
  String get welcome_message;

  /// No description provided for @marriage_focused_description.
  ///
  /// In en, this message translates to:
  /// **'Connect with compatible partners for serious marriage relationships within Islamic values and cultural traditions'**
  String get marriage_focused_description;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Step indicator text
  ///
  /// In en, this message translates to:
  /// **'Step {stepNumber} of {totalSteps}'**
  String step_indicator(int stepNumber, int totalSteps);

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Score display
  ///
  /// In en, this message translates to:
  /// **'Score: {value}'**
  String score(int value);

  /// Delete account button text
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get delete_account;

  /// Profile section title
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Placeholder text when user has no name
  ///
  /// In en, this message translates to:
  /// **'No Name'**
  String get no_name;

  /// Text to show profile
  ///
  /// In en, this message translates to:
  /// **'Show profile'**
  String get show_profile;

  /// App settings section title
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get app_settings;

  /// Change language setting option
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get change_language;

  /// English language name
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Arabic language name
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// Notifications setting option
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// About section title
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// Terms and conditions menu item
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get terms_and_conditions;

  /// No description provided for @no_added_hobbies.
  ///
  /// In en, this message translates to:
  /// **'No added hobbies'**
  String get no_added_hobbies;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @no_users_found.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get no_users_found;

  /// No description provided for @selecte_your_avatar.
  ///
  /// In en, this message translates to:
  /// **'Select your avatar'**
  String get selecte_your_avatar;

  /// No description provided for @smoker.
  ///
  /// In en, this message translates to:
  /// **'Smoker'**
  String get smoker;

  /// No description provided for @non_smoker.
  ///
  /// In en, this message translates to:
  /// **'Non-smoker'**
  String get non_smoker;

  /// No description provided for @blocked_users.
  ///
  /// In en, this message translates to:
  /// **'Blocked Users'**
  String get blocked_users;

  /// No description provided for @unblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// No description provided for @no_blocked_users.
  ///
  /// In en, this message translates to:
  /// **'No Blocked Users'**
  String get no_blocked_users;

  /// No description provided for @error_loading_blocked_users.
  ///
  /// In en, this message translates to:
  /// **'Error Loading Blocked Users'**
  String get error_loading_blocked_users;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @unblock_user.
  ///
  /// In en, this message translates to:
  /// **'Unblock User'**
  String get unblock_user;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @block_user.
  ///
  /// In en, this message translates to:
  /// **'Block User'**
  String get block_user;

  /// No description provided for @failed_to_block_user.
  ///
  /// In en, this message translates to:
  /// **'Failed to block user'**
  String get failed_to_block_user;

  /// No description provided for @failed_to_unblock_user.
  ///
  /// In en, this message translates to:
  /// **'Failed to unblock user'**
  String get failed_to_unblock_user;

  /// No description provided for @user_unblocked_successfully.
  ///
  /// In en, this message translates to:
  /// **'User unblocked successfully'**
  String get user_unblocked_successfully;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @filter_users.
  ///
  /// In en, this message translates to:
  /// **'Filter Users'**
  String get filter_users;

  /// No description provided for @age_range.
  ///
  /// In en, this message translates to:
  /// **'Age Range'**
  String get age_range;

  /// No description provided for @min_age.
  ///
  /// In en, this message translates to:
  /// **'Min Age'**
  String get min_age;

  /// No description provided for @max_age.
  ///
  /// In en, this message translates to:
  /// **'Max Age'**
  String get max_age;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @apply_filter.
  ///
  /// In en, this message translates to:
  /// **'Apply Filter'**
  String get apply_filter;

  /// No description provided for @tap_to_start_chatting.
  ///
  /// In en, this message translates to:
  /// **'Tap to start chatting'**
  String get tap_to_start_chatting;

  /// No description provided for @no_chats_yet.
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get no_chats_yet;

  /// No description provided for @start_conversation_with_matches.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation with your matches'**
  String get start_conversation_with_matches;

  /// No description provided for @no_like_yet.
  ///
  /// In en, this message translates to:
  /// **'No Like yet'**
  String get no_like_yet;

  /// No description provided for @likes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get likes;

  /// No description provided for @chats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chats;

  /// No description provided for @no_images_available.
  ///
  /// In en, this message translates to:
  /// **'No images available'**
  String get no_images_available;

  /// No description provided for @choose_as_main_image.
  ///
  /// In en, this message translates to:
  /// **'Choose as main image'**
  String get choose_as_main_image;

  /// No description provided for @choose_from_library.
  ///
  /// In en, this message translates to:
  /// **'Choose from Library'**
  String get choose_from_library;

  /// No description provided for @take_a_photo.
  ///
  /// In en, this message translates to:
  /// **'Take a Photo'**
  String get take_a_photo;

  /// No description provided for @add_image.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get add_image;

  /// No description provided for @select_two_at_least.
  ///
  /// In en, this message translates to:
  /// **'Select two at least'**
  String get select_two_at_least;

  /// No description provided for @arts.
  ///
  /// In en, this message translates to:
  /// **'Arts'**
  String get arts;

  /// No description provided for @lifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get lifestyle;

  /// No description provided for @sports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get sports;

  /// No description provided for @food.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get food;

  /// No description provided for @not_specified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get not_specified;

  /// No description provided for @this_field_is_required.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get this_field_is_required;

  /// No description provided for @you_havent_liked_any_users_yet.
  ///
  /// In en, this message translates to:
  /// **'You have not liked any users yet'**
  String get you_havent_liked_any_users_yet;

  /// No description provided for @are_you_sure_unblock_user.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to unblock {userName}?'**
  String are_you_sure_unblock_user(Object userName);

  /// No description provided for @are_you_sure_block_user.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to block {userName}? This will:\n\n• Remove them from your home page\n• Remove any existing matches\n• Prevent future chatting'**
  String are_you_sure_block_user(Object userName);

  /// No description provided for @say_hi_to.
  ///
  /// In en, this message translates to:
  /// **'Say Hi to'**
  String get say_hi_to;

  /// No description provided for @type_a_message.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get type_a_message;

  /// No description provided for @marital_status.
  ///
  /// In en, this message translates to:
  /// **'Marital Status'**
  String get marital_status;

  /// No description provided for @single.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get single;

  /// No description provided for @married.
  ///
  /// In en, this message translates to:
  /// **'Married'**
  String get married;

  /// No description provided for @divorced.
  ///
  /// In en, this message translates to:
  /// **'Divorced'**
  String get divorced;

  /// No description provided for @widowed.
  ///
  /// In en, this message translates to:
  /// **'Widowed'**
  String get widowed;

  /// No description provided for @educational_level.
  ///
  /// In en, this message translates to:
  /// **'Educational Level'**
  String get educational_level;

  /// No description provided for @high_school_diploma.
  ///
  /// In en, this message translates to:
  /// **'High School Diploma'**
  String get high_school_diploma;

  /// No description provided for @bachelors_degree.
  ///
  /// In en, this message translates to:
  /// **'Bachelor Degree'**
  String get bachelors_degree;

  /// No description provided for @masters_degree.
  ///
  /// In en, this message translates to:
  /// **'Master Degree'**
  String get masters_degree;

  /// No description provided for @phd.
  ///
  /// In en, this message translates to:
  /// **'Ph.D. (Doctor of Philosophy)'**
  String get phd;

  /// No description provided for @religion.
  ///
  /// In en, this message translates to:
  /// **'Religion'**
  String get religion;

  /// No description provided for @muslim.
  ///
  /// In en, this message translates to:
  /// **'Muslim'**
  String get muslim;

  /// No description provided for @christian.
  ///
  /// In en, this message translates to:
  /// **'Christian'**
  String get christian;

  /// No description provided for @marriage_type.
  ///
  /// In en, this message translates to:
  /// **'Marriage Type'**
  String get marriage_type;

  /// No description provided for @civil.
  ///
  /// In en, this message translates to:
  /// **'Civil'**
  String get civil;

  /// No description provided for @traditional.
  ///
  /// In en, this message translates to:
  /// **'Traditional'**
  String get traditional;

  /// No description provided for @misyar.
  ///
  /// In en, this message translates to:
  /// **'Misyar'**
  String get misyar;

  /// No description provided for @polygamy.
  ///
  /// In en, this message translates to:
  /// **'Polygamy'**
  String get polygamy;

  /// No description provided for @does_not_matter.
  ///
  /// In en, this message translates to:
  /// **'Does not matter'**
  String get does_not_matter;

  /// No description provided for @tribe_membership.
  ///
  /// In en, this message translates to:
  /// **'What is your tribal affiliation?'**
  String get tribe_membership;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @job_level.
  ///
  /// In en, this message translates to:
  /// **'Job Level'**
  String get job_level;

  /// No description provided for @manager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get manager;

  /// No description provided for @employee.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get employee;

  /// No description provided for @student.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get student;

  /// No description provided for @unemployed.
  ///
  /// In en, this message translates to:
  /// **'Unemployed'**
  String get unemployed;

  /// No description provided for @prefer_not_to_answer.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to answer'**
  String get prefer_not_to_answer;

  /// No description provided for @living_arrangement.
  ///
  /// In en, this message translates to:
  /// **'What is your vision for living after marriage?'**
  String get living_arrangement;

  /// No description provided for @at_parents_house.
  ///
  /// In en, this message translates to:
  /// **'At my parents house'**
  String get at_parents_house;

  /// No description provided for @havent_decided_yet.
  ///
  /// In en, this message translates to:
  /// **'Have not decided yet'**
  String get havent_decided_yet;

  /// No description provided for @at_parents_house_temporarily.
  ///
  /// In en, this message translates to:
  /// **'At my parents house temporarily'**
  String get at_parents_house_temporarily;

  /// No description provided for @in_my_own_house.
  ///
  /// In en, this message translates to:
  /// **'In my own house'**
  String get in_my_own_house;

  /// No description provided for @preferred_language.
  ///
  /// In en, this message translates to:
  /// **'Preferred Language'**
  String get preferred_language;

  /// No description provided for @income_level.
  ///
  /// In en, this message translates to:
  /// **'Income Level'**
  String get income_level;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @average.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get average;

  /// No description provided for @reproduction_after_marriage.
  ///
  /// In en, this message translates to:
  /// **'Reproduction After Marriage'**
  String get reproduction_after_marriage;

  /// No description provided for @after_at_least_two_years.
  ///
  /// In en, this message translates to:
  /// **'After at least three years'**
  String get after_at_least_two_years;

  /// No description provided for @as_soon_as_possible.
  ///
  /// In en, this message translates to:
  /// **'As soon as possible'**
  String get as_soon_as_possible;

  /// No description provided for @do_not_want_children.
  ///
  /// In en, this message translates to:
  /// **'Do not want children'**
  String get do_not_want_children;

  /// No description provided for @depending_on_circumstances.
  ///
  /// In en, this message translates to:
  /// **'Depending on circumstances'**
  String get depending_on_circumstances;

  /// No description provided for @allow_wife_to_work.
  ///
  /// In en, this message translates to:
  /// **'Allow Wife to Work'**
  String get allow_wife_to_work;

  /// No description provided for @yes_but_from_home.
  ///
  /// In en, this message translates to:
  /// **'Yes but from home'**
  String get yes_but_from_home;

  /// No description provided for @prayer_frequency.
  ///
  /// In en, this message translates to:
  /// **'Prayer Frequency'**
  String get prayer_frequency;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @sometimes.
  ///
  /// In en, this message translates to:
  /// **'Sometimes'**
  String get sometimes;

  /// No description provided for @never.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get never;

  /// No description provided for @physical_information.
  ///
  /// In en, this message translates to:
  /// **'Physical Information'**
  String get physical_information;

  /// No description provided for @personal_information.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personal_information;

  /// No description provided for @professional_information.
  ///
  /// In en, this message translates to:
  /// **'Professional Information'**
  String get professional_information;

  /// No description provided for @lifestyle_information.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle Information'**
  String get lifestyle_information;

  /// No description provided for @religious_information.
  ///
  /// In en, this message translates to:
  /// **'Religious Information'**
  String get religious_information;

  /// No description provided for @reproduction_plans.
  ///
  /// In en, this message translates to:
  /// **'Reproduction Plans'**
  String get reproduction_plans;

  /// No description provided for @wife_work_permission.
  ///
  /// In en, this message translates to:
  /// **'Wife Work Permission'**
  String get wife_work_permission;

  /// No description provided for @basic_information.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basic_information;

  /// No description provided for @say_hi.
  ///
  /// In en, this message translates to:
  /// **'Say Hi'**
  String get say_hi;

  /// No description provided for @how_are_you.
  ///
  /// In en, this message translates to:
  /// **'How are you?'**
  String get how_are_you;

  /// No description provided for @nice_to_meet_you.
  ///
  /// In en, this message translates to:
  /// **'Nice to meet you'**
  String get nice_to_meet_you;

  /// No description provided for @what_are_you_doing.
  ///
  /// In en, this message translates to:
  /// **'What are you doing?'**
  String get what_are_you_doing;

  /// No description provided for @how_was_your_day.
  ///
  /// In en, this message translates to:
  /// **'How was your day?'**
  String get how_was_your_day;

  /// No description provided for @good_morning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get good_morning;

  /// No description provided for @good_evening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get good_evening;

  /// No description provided for @have_a_great_day.
  ///
  /// In en, this message translates to:
  /// **'Have a great day'**
  String get have_a_great_day;

  /// No description provided for @what_are_your_hobbies.
  ///
  /// In en, this message translates to:
  /// **'What are your hobbies?'**
  String get what_are_your_hobbies;

  /// No description provided for @tell_me_about_yourself.
  ///
  /// In en, this message translates to:
  /// **'Tell me about yourself'**
  String get tell_me_about_yourself;

  /// No description provided for @communication_skills.
  ///
  /// In en, this message translates to:
  /// **'Communication Skills'**
  String get communication_skills;

  /// No description provided for @financial_planning.
  ///
  /// In en, this message translates to:
  /// **'Financial Planning'**
  String get financial_planning;

  /// No description provided for @islamic_values_description.
  ///
  /// In en, this message translates to:
  /// **'Understanding Islamic values in marriage is essential for building a strong foundation based on faith and mutual respect.'**
  String get islamic_values_description;

  /// No description provided for @marriage_planning_description.
  ///
  /// In en, this message translates to:
  /// **'Proper planning helps ensure you are ready for the responsibilities and commitments of marriage.'**
  String get marriage_planning_description;

  /// No description provided for @family_values_description.
  ///
  /// In en, this message translates to:
  /// **'Family values and cultural compatibility play an important role in successful marriages.'**
  String get family_values_description;

  /// No description provided for @communication_skills_description.
  ///
  /// In en, this message translates to:
  /// **'Effective communication is key to resolving conflicts and building understanding in marriage.'**
  String get communication_skills_description;

  /// No description provided for @financial_planning_description.
  ///
  /// In en, this message translates to:
  /// **'Financial stability and planning are important considerations for a successful marriage.'**
  String get financial_planning_description;

  /// No description provided for @tap_to_explore_resources.
  ///
  /// In en, this message translates to:
  /// **'Tap to explore marriage preparation resources'**
  String get tap_to_explore_resources;

  /// No description provided for @family_introduction_description.
  ///
  /// In en, this message translates to:
  /// **'In Islamic marriage traditions, family involvement is essential. This feature helps facilitate family introductions and involvement in the marriage preparation process.'**
  String get family_introduction_description;

  /// No description provided for @family_introduction_short_desc.
  ///
  /// In en, this message translates to:
  /// **'Involve your family in the marriage process'**
  String get family_introduction_short_desc;

  /// No description provided for @family_involvement_title.
  ///
  /// In en, this message translates to:
  /// **'Family Involvement'**
  String get family_involvement_title;

  /// No description provided for @family_involvement_description.
  ///
  /// In en, this message translates to:
  /// **'Connect with potential partners while keeping your family informed and involved in the process, respecting Islamic marriage traditions.'**
  String get family_involvement_description;

  /// No description provided for @family_verification_title.
  ///
  /// In en, this message translates to:
  /// **'Family Verification'**
  String get family_verification_title;

  /// No description provided for @family_verification_description.
  ///
  /// In en, this message translates to:
  /// **'Family members can verify profiles and provide additional context, ensuring authenticity and serious intent.'**
  String get family_verification_description;

  /// No description provided for @family_meeting_title.
  ///
  /// In en, this message translates to:
  /// **'Family Meetings'**
  String get family_meeting_title;

  /// No description provided for @family_meeting_description.
  ///
  /// In en, this message translates to:
  /// **'Facilitate respectful family-to-family introductions and meetings, following traditional Islamic marriage customs.'**
  String get family_meeting_description;

  /// No description provided for @family_blessing_title.
  ///
  /// In en, this message translates to:
  /// **'Family Blessing'**
  String get family_blessing_title;

  /// No description provided for @family_blessing_description.
  ///
  /// In en, this message translates to:
  /// **'Seek and receive family blessings and approval, which are fundamental in Islamic marriage traditions.'**
  String get family_blessing_description;

  /// No description provided for @family_introduction_note.
  ///
  /// In en, this message translates to:
  /// **'This feature emphasizes that Wedd is a marriage preparation platform, not a dating app. Family involvement is a core aspect of Islamic marriage traditions.'**
  String get family_introduction_note;

  /// No description provided for @just_now.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get just_now;

  /// Minutes ago display
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String minutes_ago(int minutes);

  /// Hours ago display
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String hours_ago(int hours);

  /// Days ago display
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String days_ago(int days);

  /// No description provided for @no_internet_connection.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get no_internet_connection;

  /// No description provided for @check_internet_connection.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again'**
  String get check_internet_connection;

  /// No description provided for @recording.
  ///
  /// In en, this message translates to:
  /// **'Recording...'**
  String get recording;

  /// No description provided for @uploading_audio.
  ///
  /// In en, this message translates to:
  /// **'Uploading audio...'**
  String get uploading_audio;

  /// No description provided for @uploading_image.
  ///
  /// In en, this message translates to:
  /// **'Uploading image...'**
  String get uploading_image;

  /// No description provided for @audio_message.
  ///
  /// In en, this message translates to:
  /// **'Audio message'**
  String get audio_message;

  /// No description provided for @playing.
  ///
  /// In en, this message translates to:
  /// **'Playing...'**
  String get playing;

  /// No description provided for @video_message.
  ///
  /// In en, this message translates to:
  /// **'Video message'**
  String get video_message;

  /// No description provided for @failed_to_load_image.
  ///
  /// In en, this message translates to:
  /// **'Failed to load image'**
  String get failed_to_load_image;
}

class _WesalLocalizationDelegate
    extends LocalizationsDelegate<WesalLocalization> {
  const _WesalLocalizationDelegate();

  @override
  Future<WesalLocalization> load(Locale locale) {
    return SynchronousFuture<WesalLocalization>(
      lookupWesalLocalization(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_WesalLocalizationDelegate old) => false;
}

WesalLocalization lookupWesalLocalization(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return WesalLocalizationAr();
    case 'en':
      return WesalLocalizationEn();
  }

  throw FlutterError(
    'WesalLocalization.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
