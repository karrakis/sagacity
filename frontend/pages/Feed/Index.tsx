import { Link } from "@inertiajs/react";
import Layout from "../../components/Layout";
import StoryCard from "../../components/StoryCard";
import type { StoryListItem } from "../../types";

type Props = {
  followed_stories: StoryListItem[];
  discovery_stories: StoryListItem[];
};

export default function FeedIndex({
  followed_stories,
  discovery_stories,
}: Props) {
  return (
    <Layout>
      <div className="space-y-10">
        <section>
          <h2 className="text-xl font-bold mb-4">Following</h2>
          {followed_stories.length === 0 ? (
            <p className="text-stone-500 text-sm">
              Nothing here yet.{" "}
              <span className="text-stone-400">
                Stories from writers you follow will appear here.
              </span>
            </p>
          ) : (
            <div className="space-y-4">
              {followed_stories.map((story) => (
                <StoryCard key={story.id} story={story} />
              ))}
            </div>
          )}
        </section>

        <section>
          <h2 className="text-xl font-bold mb-4">Discover</h2>
          {discovery_stories.length === 0 ? (
            <p className="text-stone-500 text-sm">
              No stories to discover yet.
            </p>
          ) : (
            <div className="space-y-4">
              {discovery_stories.map((story) => (
                <StoryCard key={story.id} story={story} />
              ))}
            </div>
          )}
        </section>

        <div className="text-center pt-4 border-t border-stone-100">
          <Link
            href="/stories/new"
            className="inline-flex items-center gap-2 bg-indigo-600 text-white px-5 py-2.5 rounded-lg font-medium hover:bg-indigo-700 transition-colors"
          >
            + Publish a story
          </Link>
        </div>
      </div>
    </Layout>
  );
}
