This is a starter project for the try! Swift World Interactive AI Workshop series: https://www.tryswift.co/world/

# Interactive Workshop: Build an AI-Powered Movie Search App
*Instructor: @NatashaTheRobot*
<p>The best way to learn AI is to actually build with it! This is an interactive workshop challenge where you will be building an AI-Powered Movie Search App. We will meet on Friday for a pre-building session where the conceptual ideas required for the app will be discussed. You will then be provided with a detailed step-by-step guide on how to build the app, including all the resources needed. You will then spend the week(end) building the app - any questions or obstacles you encounter can be posted in the workshop Slack channel, where you will be given support by the course instructors and fellow peers. This workshop is in collaboration with Vatsal Manot.</p>

## Project Overview

This project is an AI-powered movie search application. It's designed to showcase how to build a search experience that goes beyond simple keyword matching, leveraging AI to understand the user's intent and provide more relevant results. The application consists of two main components: a data processing pipeline and an iOS application.

## Architecture

The project has two main parts:

1.  **Data Processing:** A Python script (`csvDataProcessing/movieParser.py`) that processes and merges movie data from different CSV files.
2.  **iOS App:** A SwiftUI application that displays the movie data and allows users to search for movies.

## Data Processing

The data processing pipeline is responsible for preparing the data that will be used by the iOS application.

### The `movieParser.py` script:

*   **Purpose:** This script merges data from `imdb_top_1000.csv` and `wiki_movie_plots_deduped.csv`. It matches movies based on their titles and enriches the IMDB data with plot summaries from Wikipedia.
*   **How to run it:**
    1.  Make sure you have pandas installed (`pip install pandas`).
    2.  **Important:** The script currently uses hardcoded absolute file paths. You will need to update the paths in `movieParser.py` to match the location of the CSV files on your machine.
    3.  Run the script from the root of the project: `python3 csvDataProcessing/movieParser.py`.
*   **Output:** The script generates a new CSV file named `imdb_with_wiki_plots.csv`, which is then used to create the final `movieData.csv` that is bundled with the iOS app.

### CSV Files:

*   `imdb_top_1000.csv`: Contains basic movie information from IMDB.
*   `wiki_movie_plots_deduped.csv`: Contains movie plot summaries from Wikipedia.
*   `movieData.csv`: The final, merged data file that is used by the iOS app.

## iOS App

The iOS app is built with SwiftUI and uses SwiftData to store and manage the movie data.

### Structure:

*   **`DataManagers/CSVDataManager.swift`**: This class is responsible for parsing the `movieData.csv` file and populating the SwiftData database.
*   **`Models/MovieDataItem.swift`**: This struct represents a row in the `movieData.csv` file.
*   **`Models/MovieItem.swift`**: This is the SwiftData model that represents a movie in the app.
*   **`Views/`**: This directory contains the SwiftUI views that make up the user interface of the app.

### How it works:

1.  On the first launch, the `CSVDataManager` parses the `movieData.csv` file.
2.  The data is then stored in the SwiftData database as `MovieItem` objects.
3.  The SwiftUI views then display the data from the database.

## How to Build and Run

1.  **Run the data processing script:** Follow the instructions in the "Data Processing" section to generate the `movieData.csv` file. Make sure this file is present in the `csvDataProcessing` directory.
2.  **Open the Xcode project:** Open `AIMovieSearch.xcodeproj` in Xcode.
3.  **Build and run:** Build and run the app on the simulator or a physical device.

Skills you will learn:

* How to work with the OpenAI API
* How to Get Training Data to Experiment With
* How to work with Text Embeddings
* Retrieval-augmented generation (RAG)
* How to Implement Advanced Generalized Search (e.g. 'romantic movies in New York City')
