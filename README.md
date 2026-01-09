This is a starter project for the try! Swift World Interactive AI Workshop series: https://www.tryswift.co/world/

# Interactive Workshop: Build an AI-Powered Movie Search App
*Instructor: @NatashaTheRobot*

The best way to learn AI is to actually build with it! This is an interactive workshop challenge where you will be building an AI-Powered Movie Search App. We will meet on Friday for a pre-building session where the conceptual ideas required for the app will be discussed. You will then be provided with a detailed step-by-step guide on how to build the app, including all the resources needed. You will then spend the week(end) building the app - any questions or obstacles you encounter can be posted in the workshop Slack channel, where you will be given support by the course instructors and fellow peers. This workshop is in collaboration with Vatsal Manot.

## Project Structure

The project is divided into two main parts:

- **`AIMovieSearch/`**: This directory contains the iOS application written in Swift. The app uses SwiftUI for the user interface and SwiftData for persistence. It loads movie data from a CSV file and allows users to search for movies using natural language queries.

- **`csvDataProcessing/`**: This directory contains Python scripts responsible for preparing the movie data. These scripts fetch data from different sources, clean it, and merge it into a single CSV file (`movieData.csv`) that the iOS app consumes.

## Getting Started

Follow these steps to set up and run the project.

### Prerequisites

- **For the data processing scripts:**
  - Python 3
  - pandas (`pip install pandas`)

- **For the iOS application:**
  - Xcode 15 or later
  - An Apple Developer account (for running on a physical device)

### 1. Data Processing

The iOS application relies on a `movieData.csv` file, which you need to generate by running the Python scripts located in the `csvDataProcessing` directory.

1.  **Navigate to the data processing directory:**
    ```bash
    cd csvDataProcessing
    ```

2.  **Install dependencies:**
    ```bash
    pip install pandas
    ```

3.  **Run the scripts:**
    - First, run `movieParser.py` to merge the initial datasets:
      ```bash
      python3 movieParser.py
      ```
    - Then, run `moviePosterLinkCleaner.py` to clean up the poster links:
      ```bash
      python3 moviePosterLinkCleaner.py
      ```
    *Note: The final output of the scripts is `imdb_with_wiki_plots_large_posters.csv`. You will need to rename this file to `movieData.csv`.*

4.  **Move the data file to the Xcode project:**
    - After running the scripts, you will find a `imdb_with_wiki_plots_large_posters.csv` file in the `csvDataProcessing` directory.
    - Rename this file to `movieData.csv`.
    - Move the `movieData.csv` file into the `AIMovieSearch/` directory, replacing the existing placeholder file if one exists.

### 2. Running the iOS App

Once the `movieData.csv` file is in place, you can run the iOS application.

1.  **Open the project in Xcode:**
    - In the root directory of the project, double-click on `AIMovieSearch.xcodeproj` to open it in Xcode.

2.  **Run the app:**
    - Select a simulator (e.g., "iPhone 15 Pro") from the dropdown menu at the top of the Xcode window.
    - Click the "Run" button (the play icon) or press `Cmd+R`.

## Skills you will learn:

* How to work with the OpenAI API
* How to Get Training Data to Experiment With
* How to work with Text Embeddings
* Retrieval-augmented generation (RAG)
* How to Implement Advanced Generalized Search (e.g. 'romantic movies in New York City')
