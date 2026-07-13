import { Link } from "@inertiajs/react";
import Layout from "../../components/Layout";
import StoryCard from "../../components/StoryCard";
import type { StoryListItem } from "../../types";

type Props = {
  stories: StoryListItem[];
};

export default function StoriesIndex({ stories }: Props) {
  return (
    <Layout>
      <div className="flex items-center justify-between mb-6">
        <h1 className="text-2xl font-bold">My Stories</h1>
        <Link
          href="/stories/new"
          className="bg-indigo-600 text-white px-4 py-2 rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors"
        >
          + New story
        </Link>
      </div>

      {stories.length === 0 ? (
        <div className="text-center py-20 text-stone-400">
          <p className="text-lg">No stories yet.</p>
          <Link
            href="/stories/new"
            className="text-indigo-600 text-sm hover:underline mt-2 inline-block"
          >
            Write your first one →
          </Link>
        </div>
      ) : (
        <div className="space-y-4">
          {stories.map((story) => (
            <StoryCard key={story.id} story={story} showAuthor={false} />
          ))}
        </div>
      )}
    </Layout>
  );
}
