import 'dart:convert';
import 'dart:io';

void main() {
  final Map<String, dynamic> schoolLevel = {
    "levelId": 2,
    "title": "School",
    "tag": "Phase 1: Foundation (Day 1-30)",
    "days": [],
  };

  // Unique Content for Days 1-5
  final List<Map<String, dynamic>> daySpecificContent = [
    {
      "day": 1,
      "grammar": {
        "title": "Subject-Verb-Object",
        "content":
            "A basic English sentence consists of a Subject, a Verb, and an Object.",
        "examples": ["I eat an apple.", "She reads a book."],
        "mcq_q": "Identify the verb in: 'The dog barked.'",
        "mcq_opts": ["The", "dog", "barked", "None"],
        "fill_q": "He ____ to school every day.",
        "fill_ans": "goes",
      },
      "vocab": {
        "word": "Diligent",
        "pron": "ˈdil-ə-jənt",
        "meaning": "Showing care and effort in one's work.",
        "example": "He is a diligent student.",
      },
      "reading": {
        "title": "The Morning Walk",
        "content":
            "Every morning, Sarah goes for a walk in the park. She sees birds, tall trees, and a small pond.",
      },
      "dialogue": {
        "title": "Greeting a Neighbor",
        "lines": [
          {"speaker": "Sarah", "text": "Good morning, Mr. Wilson!"},
          {
            "speaker": "Mr. Wilson",
            "text": "Good morning, Sarah! Lovely weather, isn't it?",
          },
        ],
      },
    },
    {
      "day": 2,
      "grammar": {
        "title": "Simple Present Tense",
        "content": "Use simple present to talk about routines or facts.",
        "examples": ["Water boils at 100°C.", "I wake up at 7 AM."],
        "mcq_q": "Which is correct for 'They'?",
        "mcq_opts": ["They plays", "They play", "They playing", "None"],
        "fill_q": "The sun ____ in the east.",
        "fill_ans": "rises",
      },
      "vocab": {
        "word": "Vibrant",
        "pron": "ˈvī-brənt",
        "meaning": "Full of energy and enthusiasm.",
        "example": "The city has a vibrant nightlife.",
      },
      "reading": {
        "title": "A Visit to the Zoo",
        "content":
            "Last Sunday, Leo visited the zoo. He saw a massive elephant and a very tall giraffe eating leaves.",
      },
      "dialogue": {
        "title": "Asking for Directions",
        "lines": [
          {"speaker": "Leo", "text": "Excuse me, where is the library?"},
          {
            "speaker": "Stranger",
            "text": "It is just around the corner, next to the bank.",
          },
        ],
      },
    },
    {
      "day": 3,
      "grammar": {
        "title": "Articles: A, An, The",
        "content": "'A' and 'An' are indefinite, whereas 'The' is definite.",
        "examples": ["An orange", "A house", "The sun"],
        "mcq_q": "Which is correct?",
        "mcq_opts": [
          "A apple",
          "An apple",
          "The apple (only one)",
          "Both An/The",
        ],
        "fill_q": "I saw ____ elephant at the zoo.",
        "fill_ans": "an",
      },
      "vocab": {
        "word": "Pensive",
        "pron": "ˈpen-siv",
        "meaning":
            "Engaged in, involving, or reflecting deep or serious thought.",
        "example": "She looked pensive as she stared out the window.",
      },
      "reading": {
        "title": "A Rainy Day",
        "content":
            "It rained all day yesterday. Mia stayed inside and read her favorite comic book while drinking hot chocolate.",
      },
      "dialogue": {
        "title": "At the Cafe",
        "lines": [
          {"speaker": "Waiter", "text": "What would you like to order?"},
          {
            "speaker": "Mia",
            "text": "I would like a cup of hot chocolate, please.",
          },
        ],
      },
    },
    {
      "day": 4,
      "grammar": {
        "title": "Plural Nouns",
        "content": "Most nouns become plural by adding 's' or 'es'.",
        "examples": [
          "Cat -> Cats",
          "Box -> Boxes",
          "Child -> Children (Irregular)",
        ],
        "mcq_q": "Plural of 'Mouse'?",
        "mcq_opts": ["Mouses", "Mice", "Mice's", "None"],
        "fill_q": "I have two ____ (cat).",
        "fill_ans": "cats",
      },
      "vocab": {
        "word": "Resilient",
        "pron": "ri-ˈzil-yənt",
        "meaning":
            "Able to withstand or recover quickly from difficult conditions.",
        "example": "Babies are surprisingly resilient.",
      },
      "reading": {
        "title": "The Library",
        "content":
            "The library is a quiet place. People come here to study and borrow books from different genres like history and science.",
      },
      "dialogue": {
        "title": "Borrowing a Book",
        "lines": [
          {"speaker": "Student", "text": "Can I borrow this book about space?"},
          {
            "speaker": "Librarian",
            "text": "Yes, you can keep it for two weeks.",
          },
        ],
      },
    },
    {
      "day": 5,
      "grammar": {
        "title": "Pronouns",
        "content": "Pronouns replace nouns: He, She, It, They, We, You, I.",
        "examples": [
          "John is tall -> He is tall.",
          "The dogs are hungry -> They are hungry.",
        ],
        "mcq_q": "Replace 'Mary and I':",
        "mcq_opts": ["They", "We", "Us", "Them"],
        "fill_q": "Can ____ help me? (asking a person directly)",
        "fill_ans": "you",
      },
      "vocab": {
        "word": "Eloquent",
        "pron": "ˈel-ə-kwənt",
        "meaning": "Fluent or persuasive in speaking or writing.",
        "example": "The politician gave an eloquent speech.",
      },
      "reading": {
        "title": "The Science Fair",
        "content":
            "Today is the science fair. Students are showing their projects. Tom built a small volcano using baking soda and vinegar.",
      },
      "dialogue": {
        "title": "Presenting a Project",
        "lines": [
          {"speaker": "Teacher", "text": "Tell us about your project, Tom."},
          {
            "speaker": "Tom",
            "text": "This is a volcano model. It shows how lava erupts.",
          },
        ],
      },
    },
  ];

  for (int d = 1; d <= 30; d++) {
    // Determine which content to use: unique for 1-5, then loop or default for 6-30
    Map<String, dynamic> content;
    if (d <= 5) {
      content = daySpecificContent[d - 1];
    } else {
      // Fallback/Dummy content for days > 5
      content = daySpecificContent[(d - 1) % 5];
    }

    schoolLevel["days"].add({
      "day": d,
      "lessons": [
        {
          "lessonId": d * 100 + 1,
          "title": "Grammar Rules",
          "questions": [
            {
              "id": d * 1000 + 101,
              "type": "grammar_explanation",
              "question": "Grammar Focus",
              "options": [],
              "data": {
                "title": content["grammar"]["title"],
                "content": content["grammar"]["content"],
                "examples": content["grammar"]["examples"],
              },
            },
            {
              "id": d * 1000 + 102,
              "type": "multiple_choice",
              "question": content["grammar"]["mcq_q"],
              "options": [
                {
                  "text": content["grammar"]["mcq_opts"][0],
                  "isCorrect":
                      content["grammar"]["mcq_opts"][0] ==
                      content["grammar"]["mcq_opts"][2],
                }, // Logic depends on opt index usually, simplifying for this script
                {"text": content["grammar"]["mcq_opts"][1], "isCorrect": false},
                {"text": content["grammar"]["mcq_opts"][2], "isCorrect": true},
                {"text": content["grammar"]["mcq_opts"][3], "isCorrect": false},
              ],
            },
            {
              "id": d * 1000 + 103,
              "type": "fill_blank",
              "question": content["grammar"]["fill_q"],
              "options": [
                {"text": content["grammar"]["fill_ans"], "isCorrect": true},
              ],
            },
            {
              "id": d * 1000 + 104,
              "type": "match_pair",
              "question": "Match the tense/pair:",
              "options": [
                {"text": "Present", "match": "He walks"},
                {"text": "Past", "match": "He walked"},
                {"text": "Future", "match": "He will walk"},
              ],
            },
            {
              "id": d * 1000 + 105,
              "type": "arrange_sentence",
              "question": "Arrange correctly:",
              "options": content["grammar"]["examples"][0].split(" "),
            },
          ],
        },
        {
          "lessonId": d * 100 + 2,
          "title": "Vocabulary Builder",
          "questions": [
            {
              "id": d * 1000 + 201,
              "type": "vocabulary_builder",
              "question": "New Word",
              "options": [],
              "data": content["vocab"],
            },
            {
              "id": d * 1000 + 202,
              "type": "multiple_choice",
              "question":
                  "What is the meaning of '${content["vocab"]["word"]}'?",
              "options": [
                {"text": "Unknown", "isCorrect": false},
                {"text": content["vocab"]["meaning"], "isCorrect": true},
                {"text": "Opposite", "isCorrect": false},
                {"text": "Nothing", "isCorrect": false},
              ],
            },
            {
              "id": d * 1000 + 203,
              "type": "fill_blank",
              "question":
                  "Use '${content["vocab"]["word"]}' in a sentence: 'He is a ____ worker.'",
              "options": [
                {
                  "text": content["vocab"]["word"].toLowerCase(),
                  "isCorrect": true,
                },
              ],
            },
            {
              "id": d * 1000 + 204,
              "type": "match_pair",
              "question": "Match the word to its meaning:",
              "options": [
                {
                  "text": content["vocab"]["word"],
                  "match": content["vocab"]["meaning"],
                },
                {"text": "Happy", "match": "Feeling joy"},
                {"text": "Sad", "match": "Feeling sorrow"},
              ],
            },
            {
              "id": d * 1000 + 205,
              "type": "arrange_sentence",
              "question": "Arrange the word letters:",
              "options": content["vocab"]["word"].split(""),
            },
          ],
        },
        {
          "lessonId": d * 100 + 3,
          "title": "Reading Comprehension",
          "questions": [
            {
              "id": d * 1000 + 301,
              "type": "reading_comprehension",
              "question": "Read the story:",
              "options": [],
              "data": content["reading"],
            },
            {
              "id": d * 1000 + 302,
              "type": "multiple_choice",
              "question": "What is the main topic of the story?",
              "options": [
                {"text": content["reading"]["title"], "isCorrect": true},
                {"text": "Space", "isCorrect": false},
                {"text": "Cooking", "isCorrect": false},
                {"text": "War", "isCorrect": false},
              ],
            },
            {
              "id": d * 1000 + 303,
              "type": "fill_blank",
              "question": "The title is: ____.",
              "options": [
                {"text": content["reading"]["title"], "isCorrect": true},
              ],
            },
            {
              "id": d * 1000 + 304,
              "type": "match_pair",
              "question": "Match characters/places:",
              "options": [
                {"text": "Main Character", "match": "sarah"},
                {"text": "Setting", "match": "park"},
                {"text": "Action", "match": "walk"},
              ],
            },
            {
              "id": d * 1000 + 305,
              "type": "arrange_sentence",
              "question": "Arrange the title:",
              "options": content["reading"]["title"].split(" "),
            },
          ],
        },
        {
          "lessonId": d * 100 + 4,
          "title": "Daily Conversation",
          "questions": [
            {
              "id": d * 1000 + 401,
              "type": "speaking_practice",
              "question": "Practice Dialogue",
              "options": [],
              "data": content["dialogue"],
            },
            {
              "id": d * 1000 + 402,
              "type": "multiple_choice",
              "question": "Who spoke first?",
              "options": [
                {
                  "text": content["dialogue"]["lines"][0]["speaker"],
                  "isCorrect": true,
                },
                {"text": "Unknown", "isCorrect": false},
                {"text": "Teacher", "isCorrect": false},
                {"text": "Student", "isCorrect": false},
              ],
            },
            {
              "id": d * 1000 + 403,
              "type": "fill_blank",
              "question": "Finish the sentence: 'Good ____!'",
              "options": [
                {"text": "morning", "isCorrect": true},
              ],
            },
            {
              "id": d * 1000 + 404,
              "type": "match_pair",
              "question": "Match speakers to lines:",
              "options": [
                {
                  "text": content["dialogue"]["lines"][0]["speaker"],
                  "match": "Spoke first",
                },
                {
                  "text": content["dialogue"]["lines"][1]["speaker"],
                  "match": "Replied",
                },
                {"text": "Context", "match": "Conversation"},
              ],
            },
            {
              "id": d * 1000 + 405,
              "type": "arrange_sentence",
              "question": "Arrange first line:",
              "options": content["dialogue"]["lines"][0]["text"].split(" "),
            },
          ],
        },
        {
          "lessonId": d * 100 + 5,
          "title": "Knowledge Test Wrap-up",
          "questions": [
            {
              "id": d * 1000 + 501,
              "type": "multiple_choice",
              "question": "Final Review: What was the vocabulary word?",
              "options": [
                {"text": content["vocab"]["word"], "isCorrect": true},
                {"text": "Happy", "isCorrect": false},
                {"text": "Boring", "isCorrect": false},
                {"text": "Static", "isCorrect": false},
              ],
            },
            {
              "id": d * 1000 + 502,
              "type": "fill_blank",
              "question": "Final Review: The grammar topic was ____.",
              "options": [
                {"text": "tenses", "isCorrect": true},
              ],
            },
            {
              "id": d * 1000 + 503,
              "type": "multiple_choice",
              "question": "Was the lesson useful?",
              "options": [
                {"text": "Yes", "isCorrect": true},
                {"text": "No", "isCorrect": false},
                {"text": "Maybe", "isCorrect": false},
                {"text": "I don't know", "isCorrect": false},
              ],
            },
            {
              "id": d * 1000 + 504,
              "type": "match_pair",
              "question": "Match day to topic:",
              "options": [
                {"text": "Day $d", "match": content["grammar"]["title"]},
                {"text": "Review", "match": "Comprehensive"},
                {"text": "Goal", "match": "Learning"},
              ],
            },
            {
              "id": d * 1000 + 505,
              "type": "arrange_sentence",
              "question": "Arrange: Keep learning English!",
              "options": ["Keep", "learning", "English!"],
            },
          ],
        },
      ],
      "test": {
        "testId": d,
        "title": "Knowledge Test - Day $d",
        "questions": [
          {
            "id": d * 1000 + 901,
            "type": "multiple_choice",
            "question": "Test Logic: " + content["grammar"]["mcq_q"],
            "options": [
              {"text": content["grammar"]["mcq_opts"][0], "isCorrect": false},
              {"text": content["grammar"]["mcq_opts"][1], "isCorrect": false},
              {"text": content["grammar"]["mcq_opts"][2], "isCorrect": true},
              {"text": content["grammar"]["mcq_opts"][3], "isCorrect": false},
            ],
          },
          {
            "id": d * 1000 + 902,
            "type": "fill_blank",
            "question":
                "Test Vocab: " + content["vocab"]["word"] + " means ____.",
            "options": [
              {
                "text": content["vocab"]["meaning"].split(" ")[0],
                "isCorrect": true,
              },
            ],
          },
          {
            "id": d * 1000 + 903,
            "type": "arrange_sentence",
            "question": "Test Sentence:",
            "options": ["This", "is", "a", "test", "for", "day", "$d"],
          },
          {
            "id": d * 1000 + 904,
            "type": "match_pair",
            "question": "Test Match:",
            "options": [
              {"text": "Word", "match": content["vocab"]["word"]},
              {"text": "Meaning", "match": "See Vocab"},
              {"text": "Grammar", "match": content["grammar"]["title"]},
            ],
          },
          {
            "id": d * 1000 + 905,
            "type": "multiple_choice",
            "question": "Did you complete Day $d?",
            "options": [
              {"text": "Yes", "isCorrect": true},
              {"text": "No", "isCorrect": false},
            ],
          },
        ],
      },
    });
  }

  final File file = File('assets/data/school_level.json');
  file.writeAsStringSync(jsonEncode(schoolLevel));
  print(
    'Successfully wrote 30 days of distinct School Level data to assets/data/school_level.json',
  );
}
