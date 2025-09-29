import from byllm.llm { Model }

glob llm = Model(model_name="gpt-4o", verbose=False);

obj StoreItem {
    has code: int,
        name: str = "";
}

obj Book(StoreItem) {
    has author: str,
        price: float;
}

obj Bookstore {
    has available_books: list =
        [Book(code=101, name="The Algorithmic Man", author="A. Turing", price=19.99),
         Book(code=202, name="Spatial Programming for Dummies", author="J. Smith", price=29.50),
         Book(code=303, name="Graph Theory Explained", author="E. Euler", price=15.75)];

    def display_books {
        print("\n--- Available Books ---");
        for book in self.available_books {
            print(f"Code: {book.code} | Title: {book.name} | Author: {book.author} | Price: ${book.price}");
        }
        print("-----------------------\n");
    }

    def select_book {
        self.display_books();
        while True {
            code_guess = input("Enter the 3-digit book code (or 'exit'): ");
            if code_guess.lower() == "exit" {
                print("Thank you for visiting the bookstore! 👋");
                break;
            }
            if code_guess.isdigit() {
                self.process_selection(int(code_guess));
                break;
            } else {
                print("Invalid input. Please enter a number or 'exit'.");
            }
        }
    }

    def process_selection(code: int) {
        selected_book = null;
        for book in self.available_books {
            if book.code == code {
                selected_book = book;
                break;
            }
        }
        if selected_book != null {
            print("\n✅ Selection Successful!");
            print(f"You have chosen: {selected_book.name}");
            print(f"By: {selected_book.author}");
            print(f"Price: ${selected_book.price}");
            # Generate AI description for this book
            desc = generate_book_description(selected_book.name, selected_book.author) ;
            print(f"AI Description: {desc}");
        } else {
            print(f"\n❌ Error: Book code {code} not found. Please try again.");
            self.select_book();
        }
    }
}

def generate_book_description(title: str, author: str) -> str by llm() {
    # This function uses AI model to generate a description
}

with entry {
    store = Bookstore();
    store.select_book();
}