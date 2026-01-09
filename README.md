# AI-Powered Movie Search App

This project is a starter kit for building an AI-powered movie search application for iOS. It was originally created for the try! Swift World Interactive AI Workshop series.

## Project Overview

The project consists of two main components:

1.  **A data processing pipeline:** A set of Python scripts that clean and process movie data from various CSV files.
2.  **An iOS application:** A Swift-based iOS app that allows users to search for movies using natural language queries.

The app uses text embeddings and retrieval-augmented generation (RAG) to provide advanced search capabilities, allowing users to search for movies based on concepts like "romantic movies in New York City."

## Prerequisites

Before you begin, ensure you have the following installed:

*   Xcode 15 or later
*   Python 3.x
*   pip (Python package installer)

## Getting Started

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/tryswift/interactive-workshop-ai-movie-search.git
    cd interactive-workshop-ai-movie-search
    ```

2.  **Install Python dependencies:**
    Navigate to the `csvDataProcessing` directory and install the required packages using `pip`:
    ```bash
    cd csvDataProcessing
    pip install -r requirements.txt
    ```

3.  **Run the data processing scripts:**
    From within the `csvDataProcessing` directory, run the following scripts in order:
    ```bash
    python movieParser.py
    python moviePosterLinkCleaner.py
    ```
    These scripts will generate a `movieData.csv` file, which is used by the iOS app.

4.  **Open the Xcode project:**
    Open the `AIMovieSearch.xcodeproj` file in Xcode.

5.  **Run the app:**
    Build and run the app in the Xcode simulator or on a physical device.

## Project Structure

*   `AIMovieSearch/`: Contains the source code for the iOS application, written in Swift.
    *   `DataManagers/`: Handles loading and parsing the movie data.
    *   `Models/`: Defines the data models for the app.
    *   `Views/`: Contains the SwiftUI views for the user interface.
*   `AIMovieSearch.xcodeproj/`: The Xcode project file.
*   `csvDataProcessing/`: Contains the Python scripts for data processing.
    *   `imdb_top_1000.csv`, `wiki_movie_plots_deduped.csv`: Raw data files.
    *   `movieParser.py`: Merges the raw data files.
    *   `moviePosterLinkCleaner.py`: Cleans the movie poster links.
    *   `movieData.csv`: The final, processed data file used by the iOS app.
*   `README.md`: This file.
