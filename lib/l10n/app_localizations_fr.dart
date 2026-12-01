// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Kulampo';

  @override
  String get welcome => 'Bienvenue';

  @override
  String get loginGoogle => 'Continuer avec Google';

  @override
  String get loginApple => 'Continuer avec Apple';

  @override
  String get loginEmail => 'Continuer avec l\'e-mail';

  @override
  String get iAmFan => 'Je suis fan';

  @override
  String get iAmArtist => 'Je suis artiste/politicien';

  @override
  String get navHome => 'Accueil';

  @override
  String get navDiscover => 'Découvrir';

  @override
  String get navEvents => 'Événements';

  @override
  String get navMessages => 'Messages';

  @override
  String get navProfile => 'Profil';

  @override
  String get follow => 'Suivre';

  @override
  String get following => 'Abonné';

  @override
  String get notifications => 'Notifications';

  @override
  String get fansGroup => 'Groupe de fans';

  @override
  String get settings => 'Paramètres';

  @override
  String get language => 'Langue';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get comingSoonVideo => 'Bientôt : publiez vos vidéos directement';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get signIn => 'Se connecter';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get noAccount => 'Pas de compte ? Inscrivez-vous';

  @override
  String get haveAccount => 'Déjà un compte ? Connectez-vous';

  @override
  String get or => 'ou';

  @override
  String get checkEmail => 'Nous vous avons envoyé un e-mail de confirmation';

  @override
  String get errorGeneric => 'Une erreur est survenue, réessayez';

  @override
  String get chooseRole => 'Comment utiliserez-vous Kulampo ?';

  @override
  String get fanDesc => 'Suivez des artistes et recevez leurs actus';

  @override
  String get artistDesc => 'Gérez votre page, vos posts et vos concerts';

  @override
  String get displayName => 'Nom affiché';

  @override
  String get save => 'Enregistrer';

  @override
  String get saved => 'Enregistré';

  @override
  String get cancel => 'Annuler';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountConfirm =>
      'Votre compte et toutes vos données seront supprimés définitivement. Continuer ?';

  @override
  String get delete => 'Supprimer';

  @override
  String get accessibility => 'Déclaration d\'accessibilité';

  @override
  String get comingSoon => 'Bientôt';

  @override
  String get role => 'Type de compte';

  @override
  String get myPage => 'Ma page';

  @override
  String get createPage => 'Créer une page artiste';

  @override
  String get editPage => 'Modifier la page';

  @override
  String get artistName => 'Nom de l\'artiste';

  @override
  String get category => 'Catégorie';

  @override
  String get categoryOther => 'Quelle catégorie ?';

  @override
  String get bio => 'À propos';

  @override
  String get links => 'Liens';

  @override
  String get website => 'Site web';

  @override
  String get pickAvatar => 'Choisir la photo de profil';

  @override
  String get pickCover => 'Choisir l\'image de couverture';

  @override
  String get verified => 'Compte vérifié';

  @override
  String get posts => 'Publications';

  @override
  String get nameRequired => 'Le nom est requis';

  @override
  String get createPagePrompt =>
      'Vous n\'avez pas encore de page artiste. Créons-la';

  @override
  String get feed => 'Fil';

  @override
  String get myArtists => 'Mes artistes';

  @override
  String get search => 'Rechercher un artiste';

  @override
  String get all => 'Tous';

  @override
  String get popular => 'Populaires';

  @override
  String followers(int count) {
    return '$count abonnés';
  }

  @override
  String get noResults => 'Aucun artiste trouvé';

  @override
  String get pickFirstArtists => 'Qui voulez-vous suivre ?';

  @override
  String get pickFirstArtistsSub =>
      'Choisissez quelques artistes, vous pourrez en ajouter d\'autres';

  @override
  String get continueBtn => 'Continuer';

  @override
  String get skip => 'Passer';

  @override
  String get noFollowsYet => 'Vous ne suivez encore aucun artiste';

  @override
  String get discoverArtists => 'Découvrir des artistes';

  @override
  String get newPost => 'Nouvelle publication';

  @override
  String get whatsNew => 'Quoi de neuf ?';

  @override
  String get addPhotos => 'Photos (jusqu\'à 4)';

  @override
  String get youtubeLink => 'Lien YouTube';

  @override
  String get linkUrl => 'Lien';

  @override
  String get schedule => 'Programmer';

  @override
  String scheduledFor(String date) {
    return 'Programmé pour $date';
  }

  @override
  String get publish => 'Publier';

  @override
  String get comments => 'Commentaires';

  @override
  String get writeComment => 'Écrire un commentaire';

  @override
  String get send => 'Envoyer';

  @override
  String get like => 'J\'aime';

  @override
  String get report => 'Signaler';

  @override
  String get reportReason => 'Pourquoi signalez-vous ?';

  @override
  String get reasonSpam => 'Spam';

  @override
  String get reasonOffensive => 'Contenu offensant';

  @override
  String get reasonFake => 'Faux ou usurpation';

  @override
  String get reasonOther => 'Autre';

  @override
  String get reportSent => 'Merci, votre signalement a été envoyé';

  @override
  String get deletePost => 'Supprimer la publication';

  @override
  String get deletePostConfirm => 'Supprimer cette publication ?';

  @override
  String get openInYoutube => 'Regarder sur YouTube';

  @override
  String get emptyPost => 'La publication est vide';

  @override
  String get invalidYoutube => 'Lien YouTube invalide';

  @override
  String get noPostsYet => 'Aucune publication pour l\'instant';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get removePhoto => 'Retirer la photo';

  @override
  String get playVideo => 'Lire la vidéo';

  @override
  String get addEvent => 'Ajouter un événement';

  @override
  String get editEvent => 'Modifier l\'événement';

  @override
  String get eventTitle => 'Titre';

  @override
  String get eventKind => 'Type';

  @override
  String get kindShow => 'Concert';

  @override
  String get kindLecture => 'Conférence';

  @override
  String get kindConference => 'Congrès';

  @override
  String get kindMeeting => 'Rencontre';

  @override
  String get kindOther => 'Autre';

  @override
  String get dateTime => 'Date et heure';

  @override
  String get venue => 'Lieu';

  @override
  String get city => 'Ville';

  @override
  String get location => 'Emplacement sur la carte';

  @override
  String get pickLocation => 'Choisir l\'emplacement';

  @override
  String get searchAddress => 'Rechercher une adresse ou un lieu';

  @override
  String get tapMapToPick => 'Vous pouvez aussi toucher la carte';

  @override
  String get confirm => 'Confirmer';

  @override
  String get ticketsLink => 'Lien billetterie';

  @override
  String get buyTickets => 'Billets';

  @override
  String get notes => 'Plus de détails';

  @override
  String get titleRequired => 'Le titre et la date sont requis';

  @override
  String get deleteEvent => 'Supprimer l\'événement';

  @override
  String get noEvents => 'Aucun événement à venir';

  @override
  String get fromMyArtists => 'Mes artistes';

  @override
  String get nearMe => 'Près de moi';

  @override
  String get useMyLocation => 'Utiliser ma position';

  @override
  String get orSearchCity => 'ou rechercher une ville';

  @override
  String get locationDenied =>
      'Pas d\'accès à la position. Recherchez une ville';

  @override
  String kmAway(int km) {
    return '$km km';
  }

  @override
  String withinKm(int km) {
    return 'Dans un rayon de $km km';
  }

  @override
  String get listView => 'Liste';

  @override
  String get mapView => 'Carte';

  @override
  String get openInMaps => 'Itinéraire';

  @override
  String notifNewPost(String artist) {
    return '$artist a publié un nouveau post';
  }

  @override
  String notifNewEvent(String artist, String title) {
    return '$artist – $title';
  }

  @override
  String get notifSettings => 'Paramètres des notifications';

  @override
  String get notifPosts => 'Nouvelles publications';

  @override
  String get notifEvents => 'Nouveaux événements';

  @override
  String get onlyMyRegion => 'Événements seulement près de chez moi';

  @override
  String get myRegion => 'Ma zone';

  @override
  String get myRegionNotSet => 'Non défini — touchez pour choisir';

  @override
  String get noNotifications => 'Aucune notification';

  @override
  String get writeMessage => 'Écrire un message';

  @override
  String get followToChat => 'Suivez l\'artiste pour écrire dans le groupe';

  @override
  String get groupClosed => 'Le groupe est fermé pour le moment';

  @override
  String get groupOpen => 'Groupe de fans ouvert';

  @override
  String get dmsOpen => 'Accepter les messages privés';

  @override
  String get sendMessage => 'Message';

  @override
  String get blockedWord => 'Le message contient un mot interdit';

  @override
  String get blockUser => 'Bloquer l\'utilisateur';

  @override
  String get blockFromGroup => 'Bloquer du groupe et des messages';

  @override
  String get userBlocked => 'Utilisateur bloqué';

  @override
  String get blockedByArtist =>
      'L\'artiste vous a bloqué du groupe et des messages';

  @override
  String get noMessages => 'Pas encore de messages';

  @override
  String get dmsClosed => 'Cet artiste n\'accepte pas de messages privés';

  @override
  String get artistBadge => 'Artiste';

  @override
  String get team => 'Équipe';

  @override
  String get inviteMember => 'Inviter un membre';

  @override
  String get inviteHint => 'La personne doit s\'inscrire avec cet e-mail';

  @override
  String get roleOwner => 'Propriétaire';

  @override
  String get roleManager => 'Gestionnaire – tout sauf supprimer la page';

  @override
  String get roleEditor => 'Éditeur – publications';

  @override
  String get roleEvents => 'Événements – agenda';

  @override
  String get roleModerator => 'Modérateur – groupe et messages';

  @override
  String get invitePending => 'En attente';

  @override
  String get inviteSent => 'Invitation enregistrée';

  @override
  String get remove => 'Retirer';

  @override
  String get myTeams => 'Pages que j\'aide à gérer';

  @override
  String invitedToTeam(String artist) {
    return '$artist vous invite dans son équipe';
  }

  @override
  String get accept => 'Accepter';

  @override
  String get decline => 'Refuser';

  @override
  String get leaveTeam => 'Quitter l\'équipe';

  @override
  String get emailInvalid => 'E-mail invalide';

  @override
  String get requestVerification => 'Demander le badge vérifié';

  @override
  String get proofUrl => 'Lien vers votre compte officiel';

  @override
  String get proofHint =>
      'Ex. Instagram ou YouTube vérifié. Ajoutez « Kulampo » à la bio';

  @override
  String get requestSent => 'Demande envoyée';

  @override
  String get requestPending => 'Demande en cours d\'examen';

  @override
  String get requestRejected =>
      'La demande précédente a été refusée. Réessayez';

  @override
  String get fanMode => 'Mode fan';

  @override
  String get artistMode => 'Mode artiste';

  @override
  String get myPosts => 'Publications';

  @override
  String get fans => 'Fans';

  @override
  String get manage => 'Gestion';

  @override
  String get totalLikes => 'J\'aime';

  @override
  String get followersLabel => 'Abonnés';

  @override
  String get nextEvent => 'Prochain événement';

  @override
  String get promoTools => 'Outils de promotion';

  @override
  String promoLocked(int count) {
    return 'Débloqué à 1 000 abonnés ($count/1000)';
  }

  @override
  String get pageSettings => 'Paramètres de la page';

  @override
  String get personalSettings => 'Mon compte';

  @override
  String get choosePage => 'Choisir la page';

  @override
  String get getTheApp => 'Télécharger l\'app';

  @override
  String get scanToDownload =>
      'Scannez avec votre téléphone pour obtenir Kulampo';

  @override
  String get writeNewPost => 'Écrire une publication';

  @override
  String get phone => 'Numéro de téléphone';

  @override
  String get phoneHint => 'Jamais affiché';

  @override
  String get phoneInvalid => 'Numéro invalide';

  @override
  String get countryCode => 'Indicatif';

  @override
  String get verifyPhone => 'Vérifier le téléphone';

  @override
  String get phoneVerified => 'Téléphone vérifié';

  @override
  String get sendCode => 'Envoyer un code SMS';

  @override
  String get enterCode => 'Le code reçu';

  @override
  String get smsNotReady => 'La vérification par SMS n\'est pas encore active';

  @override
  String get codeWrong => 'Code erroné ou expiré';

  @override
  String get artistPhoneRequired =>
      'Vérifiez votre téléphone pour ouvrir une page';

  @override
  String get newPage => 'Autre page artiste';

  @override
  String get pageRequest => 'Demander une autre page';

  @override
  String get pageRequestIntro =>
      'Vous pouvez ouvrir 2 pages. Une page de plus nécessite une validation. Dites-nous pourquoi';

  @override
  String get existingPages => 'Vos pages actuelles';

  @override
  String get requestedName => 'Nom de la nouvelle page';

  @override
  String get reasonLabel => 'Pourquoi une page de plus ?';

  @override
  String get reasonTooShort => 'Écrivez au moins une phrase';

  @override
  String get sendRequest => 'Envoyer la demande';

  @override
  String get requestApproved => 'Approuvé ! Vous pouvez créer la page';

  @override
  String get requestDeclined => 'Demande de page refusée';

  @override
  String get requestNeedsInfo =>
      'Nous avons besoin de précisions sur votre demande';

  @override
  String get adminAsks => 'Question de l\'équipe Kulampo';

  @override
  String get yourAnswer => 'Votre réponse';

  @override
  String get sendAnswer => 'Envoyer la réponse';

  @override
  String get edit => 'Modifier';

  @override
  String get edited => 'modifié';

  @override
  String get editHint =>
      'Petites corrections uniquement, jusqu\'à 24 h après publication';

  @override
  String get editTooBig =>
      'Seules les petites corrections sont permises. Pour plus, écrivez-en un nouveau';

  @override
  String get editWindowClosed => 'Plus de 24 h, modification impossible';

  @override
  String get editTextOnly => 'Seul le texte peut être modifié';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfUse => 'Conditions d\'utilisation';

  @override
  String get agreeTerms =>
      'En vous inscrivant, vous acceptez les Conditions et la Politique de confidentialité';

  @override
  String get openPhoto => 'Ouvrir la photo';
}
