This is a starter project for the try! Swift World Interactive AI Workshop series: https://www.tryswift.co/world/

# Interactive Workshop: Build an AI-Powered Movie Search App
*Instructor: @NatashaTheRobot*
<p>The best way to learn AI is to actually build with it! This is an interactive workshop challenge where you will be building an AI-Powered Movie Search App. We will meet on Friday for a pre-building session where the conceptual ideas required for the app will be discussed. You will then be provided with a detailed step-by-step guide on how to build the app, including all the resources needed. You will then spend the week(end) building the app - any questions or obstacles you encounter can be posted in the workshop Slack channel, where you will be given support by the course instructors and fellow peers. This workshop is in collaboration with Vatsal Manot.</p>

## Project Structure

The project is divided into two main parts:

- **AIMovieSearch**: This directory contains the iOS application code.
- **csvDataProcessing**: This directory contains the Python scripts used for data processing.

## Prerequisites

To get started, you will need the following tools:

- Xcode 15 or later
- Python 3.x
- pip (Python package installer)

## Setup

1. **Install Python dependencies**:
   Open your terminal and navigate to the `csvDataProcessing` directory. Then, run the following command to install the required libraries:
   ```
   pip install pandas
   ```
2. **Run the data processing scripts**:
   While in the `csvDataProcessing` directory, run the following scripts in order:
   ```
   python movieParser.py
   python moviePosterLinkCleaner.py
   ```
   These scripts will generate a `movieData.csv` file in the same directory.
3. **Move the CSV file**:
   Move the generated `movieData.csv` file to the `AIMovieSearch` directory.

## Running the App

1. **Open the project in Xcode**:
   Navigate to the `AIMovieSearch` directory and open the `AIMovieSearch.xcodeproj` file in Xcode.
2. **Build and run**:
   Select a simulator or a physical device and click the "Run" button to build and run the application.

Skills you will learn:

* How to work with the OpenAI API
* How to Get Training Data to Experiment With
* How to work with Text Embeddings
* Retrieval-augmented generation (RAG)
* How to Implement Advanced Generalized Search (e.g. 'romantic movies in New York City')
