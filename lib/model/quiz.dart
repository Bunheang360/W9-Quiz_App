class Quiz {
  final String question;
  final List<String> answers;

  const Quiz (this.question, this.answers);

  List<String> getShuffleAnswers(){
    final shuffledList = List.of(answers); //uses final because I want to make sure that the shuffled list of answer cannot be re-assign
    shuffledList.shuffle();
    return shuffledList;
  }
}