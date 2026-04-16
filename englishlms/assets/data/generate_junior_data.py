
import json

def generate_junior_level():
    days = []
    
    # helper for multiple choice
    def mc(id, q, options, correct_idx):
        opts = []
        for i, opt in enumerate(options):
            opts.append({"text": opt, "isCorrect": i == correct_idx})
        return {"id": id, "type": "multiple_choice", "question": q, "options": opts}

    # Day 1 - Unique
    days.append({
        "day": 1,
        "lessons": [
            {
                "lessonId": 11, 
                "title": "Alphabet A-E & Phonics", 
                "questions": [
                    mc(111, "Which letter sounds like 'Ah'?", ["A", "B", "C"], 0),
                    mc(112, "Choose the letter that comes after B.", ["A", "C", "D"], 1),
                    mc(113, "Which letter is for 'Elephant'?", ["E", "A", "B"], 0),
                    mc(114, "Identify the capital letter for 'd'.", ["D", "B", "P"], 0),
                    mc(115, "Which letter starts the word 'Cat'?", ["K", "C", "S"], 1)
                ]
            },
            {
                "lessonId": 12, 
                "title": "Basic Words: Animals", 
                "questions": [
                    mc(121, "Which animal says 'Meow'?", ["Dog", "Cat", "Lion"], 1),
                    mc(122, "Which animal has a long trunk?", ["Elephant", "Tiger", "Horse"], 0),
                    mc(123, "Choose the animal that bark.", ["Cat", "Dog", "Bird"], 1),
                    mc(124, "This animal gives us milk.", ["Lion", "Cow", "Tiger"], 1),
                    mc(125, "Which is a pet animal?", ["Rabbit", "Lion", "Wolf"], 0)
                ]
            },
            {
                "lessonId": 13, 
                "title": "Daily Use: Greetings", 
                "questions": [
                    mc(131, "What do we say in the morning?", ["Good Morning", "Good Night", "Goodbye"], 0),
                    mc(132, "When you meet someone, you say...", ["Hello", "Sleep", "Eat"], 0),
                    mc(133, "What do we say before sleeping?", ["Good Night", "Hi", "Morning"], 0),
                    mc(134, "If you want something, say...", ["Please", "Go", "No"], 0),
                    mc(135, "When you get a gift, say...", ["Thank You", "Yes", "Hello"], 0)
                ]
            },
            {
                "lessonId": 14, 
                "title": "Listening Practice: Sounds", 
                "questions": [
                    mc(141, "Listen to the sound 'Bah'. Which letter is it?", ["B", "D", "P"], 0),
                    mc(142, "Which letter sounds like 'Sss'?", ["S", "C", "Z"], 0),
                    mc(143, "Which letter sounds like 'Puh'?", ["B", "P", "T"], 1),
                    mc(144, "Which letter sounds like 'Mmm'?", ["N", "M", "W"], 1),
                    mc(145, "Which letter sounds like 'Tuh'?", ["D", "T", "F"], 1)
                ]
            },
            {
                "lessonId": 15, 
                "title": "Picture Learning: Body Parts", 
                "questions": [
                    mc(151, "We see with our...", ["Eyes", "Feet", "Hands"], 0),
                    mc(152, "We walk with our...", ["Ears", "Feet", "Eyes"], 1),
                    mc(153, "We hear with our...", ["Ears", "Nose", "Mouth"], 0),
                    mc(154, "We eat with our...", ["Mouth", "Eyes", "Hair"], 0),
                    mc(155, "We smell with our...", ["Legs", "Nose", "Hands"], 1)
                ]
            }
        ],
        "test": {"testId": 1, "title": "Day 1 Test", "questions": [mc(191, "A is for...", ["Apple", "Bat", "Cat"], 0), mc(192, "B is for...", ["Ball", "Ant", "Egg"], 0), mc(193, "C is for...", ["Cat", "Dog", "Fish"], 0), mc(194, "D is for...", ["Dog", "Apple", "Boy"], 0), mc(195, "E is for...", ["Egg", "Cup", "Fan"], 0)]}
    })

    # Day 2 - Unique
    days.append({
        "day": 2,
        "lessons": [
            {
                "lessonId": 21, 
                "title": "Alphabet F-J & Phonics", 
                "questions": [
                    mc(211, "Which letter is for 'Fish'?", ["F", "G", "H"], 0),
                    mc(212, "Which letter is for 'Hat'?", ["A", "H", "I"], 1),
                    mc(213, "Identify the letter 'J'.", ["I", "J", "L"], 1),
                    mc(214, "Which letter sounds like 'Guh'?", ["G", "C", "K"], 0),
                    mc(215, "Which letter comes after I?", ["H", "J", "K"], 1)
                ]
            },
            {
                "lessonId": 22, 
                "title": "Basic Words: Fruits", 
                "questions": [
                    mc(221, "Which fruit is yellow?", ["Banana", "Apple", "Grape"], 0),
                    mc(222, "Which fruit is red and crunchy?", ["Apple", "Orange", "Mango"], 0),
                    mc(223, "Which fruit is round and orange?", ["Orange", "Pear", "Berry"], 0),
                    mc(224, "Choose the fruit with many seeds.", ["Mango", "Watermelon", "Cherry"], 1),
                    mc(225, "Grapes are usually green or...", ["Red", "Purple", "White"], 1)
                ]
            },
            {
                "lessonId": 23, 
                "title": "Daily Use: Basic Needs", 
                "questions": [
                    mc(231, "I am thirsty. I want...", ["Water", "Food", "Toy"], 0),
                    mc(232, "I am hungry. I want...", ["Milk", "Food", "Book"], 1),
                    mc(233, "I am sleepy. I want to...", ["Run", "Sleep", "Play"], 1),
                    mc(234, "It is cold. I want my...", ["Jacket", "T-shirt", "Hat"], 0),
                    mc(235, "I want to wash my hands with...", ["Soap", "Paper", "Milk"], 0)
                ]
            },
            {
                "lessonId": 24, 
                "title": "Speaking Practice: Introduction", 
                "questions": [
                    mc(241, "How do you say your name?", ["My name is...", "I am happy", "This is a cat"], 0),
                    mc(242, "How do you say your age?", ["I am 5 years old", "I like milk", "Hello"], 0),
                    mc(243, "How do you ask 'How are you?'", ["How are you?", "What is this?", "Where is it?"], 0),
                    mc(244, "Response to 'How are you?'", ["I am fine", "No", "Bye"], 0),
                    mc(245, "How do you say goodbye?", ["Goodbye", "Hi", "Please"], 0)
                ]
            },
            {
                "lessonId": 25, 
                "title": "Picture Learning: House Items", 
                "questions": [
                    mc(251, "We sleep on a...", ["Bed", "Table", "Chair"], 0),
                    mc(252, "We sit on a...", ["Chair", "Fan", "Window"], 0),
                    mc(253, "We keep food cold in a...", ["Fridge", "Oven", "Box"], 0),
                    mc(254, "We drink water from a...", ["Glass", "Plate", "Spoon"], 0),
                    mc(255, "We watch shows on a...", ["TV", "Door", "Wall"], 0)
                ]
            }
        ],
        "test": {"testId": 2, "title": "Day 2 Test", "questions": [mc(291, "F is for...", ["Fish", "Ant", "Ball"], 0), mc(292, "G is for...", ["Goat", "Cat", "Dog"], 0), mc(293, "H is for...", ["Hen", "Egg", "Fish"], 0), mc(294, "I is for...", ["Igloo", "Apple", "Boy"], 0), mc(295, "J is for...", ["Jug", "Cup", "Fan"], 0)]}
    })

    # Day 3 to 30 - Generated based on topics
    topics = [
        ("Animals", "Lion", "Wild Animals"),
        ("Fruits", "Mango", "Summer Fruits"),
        ("Family", "Mother", "Family Members"),
        ("Greetings", "Hello", "Polite Greetings"),
        ("School Items", "Pencil", "My Bag"),
        ("Colors", "Red", "Primary Colors"),
        ("Numbers", "One", "Counting 1-10"),
        ("Shapes", "Circle", "Round Objects"),
        ("Body Parts", "Hands", "Our Body"),
        ("Actions", "Run", "I Can..."),
        ("Birds", "Parrot", "Colorful Birds"),
        ("Vegetables", "Carrot", "Healthy Food"),
        ("Vehicles", "Car", "Moving Fast"),
        ("Weather", "Sunny", "Today is..."),
        ("Emotions", "Happy", "I Feel..."),
        ("Insects", "Ant", "Tiny Friends"),
        ("Toys", "Ball", "Let's Play"),
        ("Food", "Bread", "Breakfast"),
        ("Drinks", "Milk", "Healthy Drinks"),
        ("Nature", "Tree", "Green World"),
        ("Sky", "Moon", "Night Sky"),
        ("Sea Animals", "Fish", "Under Water"),
        ("Jobs", "Doctor", "Who Helps Us?"),
        ("Places", "Park", "Let's Visit"),
        ("Time", "Day", "Sun and Moon"),
        ("Alphabet Review", "A-Z", "Final Practice"),
        ("Vocabulary Review", "Words", "Final Word Fun"),
        ("Final Mix", "Mixed", "Review All Topics")
    ]

    for d in range(3, 31):
        idx = (d - 3) % len(topics)
        topic, word, subtopic = topics[idx]
        day_lessons = []
        for l in range(1, 6):
            l_id = d*10+l
            l_title = f"{topic}: {subtopic} - {l}"
            l_questions = []
            for q in range(1, 6):
                q_id = d*1000 + l*100 + q
                l_questions.append(mc(q_id, f"Question {q} about {topic}: {word}", [word, f"Not {word}", "Something else"], 0))
            day_lessons.append({"lessonId": l_id, "title": l_title, "questions": l_questions})
            
        days.append({
            "day": d,
            "lessons": day_lessons,
            "test": {"testId": d, "title": f"Day {d} Test", "questions": [mc(d*1000+991, f"Review {topic}", [word, "Wrong"], 0) for _ in range(5)]}
        })

    full_data = {
        "levelId": 1,
        "title": "Junior",
        "tag": "Basic Foundation",
        "days": days
    }

    with open(r'd:\intern-project\englishlms\assets\data\junior_level.json', 'w') as f:
        json.dump(full_data, f, indent=2)

if __name__ == "__main__":
    generate_junior_level()
