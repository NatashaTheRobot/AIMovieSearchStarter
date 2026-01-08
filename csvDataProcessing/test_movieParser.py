import unittest
import pandas as pd
from movieParser import preprocess_title

class TestMovieParser(unittest.TestCase):

    def test_preprocess_title(self):
        self.assertEqual(preprocess_title("The Shawshank Redemption"), "the shawshank redemption")
        self.assertEqual(preprocess_title("The Godfather: Part II"), "the godfather part ii")
        self.assertEqual(preprocess_title("12 Angry Men"), "12 angry men")
        self.assertEqual(preprocess_title("Schindler's List"), "schindlers list")

    def test_merge_logic(self):
        # Create dummy dataframes
        imdb_data = {'Series_Title': ['The Shawshank Redemption', 'The Godfather'], 'Released_Year': ['1994', '1972']}
        wiki_data = {'Title': ['The Shawshank Redemption', 'The Godfather'], 'Plot': ['Plot 1', 'Plot 2']}
        imdb_df = pd.DataFrame(imdb_data)
        wiki_df = pd.DataFrame(wiki_data)

        # Preprocess titles
        imdb_df['Processed_Title'] = imdb_df['Series_Title'].apply(preprocess_title)
        wiki_df['Processed_Title'] = wiki_df['Title'].apply(preprocess_title)

        # Merge
        imdb_df['Wiki_Plot'] = ''
        for index, row in imdb_df.iterrows():
            title = row['Processed_Title']
            matching_plots = wiki_df[(wiki_df['Processed_Title'] == title)]['Plot']
            if not matching_plots.empty:
                imdb_df.at[index, 'Wiki_Plot'] = matching_plots.iloc[0]

        # Assert
        self.assertEqual(imdb_df.loc[0, 'Wiki_Plot'], 'Plot 1')
        self.assertEqual(imdb_df.loc[1, 'Wiki_Plot'], 'Plot 2')

if __name__ == '__main__':
    unittest.main()
