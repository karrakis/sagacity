import { useState } from "react";
import { Link, router, usePage } from "@inertiajs/react";
import Layout from "../../components/Layout";
import StarRating from "../../components/StarRating";
import type { StoryListItem, Chapter, SharedProps } from "../../types";

type Props = {
  story: StoryListItem;
  chapters: Chapter[];
  is_author: boolean;
};

export default function StoriesShow({ story, chapters, is_author }: Props) {
  const { auth } = usePage<SharedProps>().props;
  const [pendingRating, setPendingRating] = useState<number | null>(null);

  function submitRating(value: number) {
    setPendingRating(value);
    router.post(
      `/stories/${story.id}/rating`,
      { rating: { value } },
      {
        onFinish: () => setPendingRating(null),
      },
    );
  }

  function toggleSave(saving: boolean) {
    if (saving) {
      router.post(`/stories/${story.id}/saved_story`);
    } else {
      router.delete(`/stories/${story.id}/saved_story`);
    }
  }

  function followAuthor() {
    router.post("/follows", { followed_id: story.author.id });
  }

  return (
    <Layout>
      <div className="space-y-8">
        {/* Story header */}
        <div>
          <div className="flex items-start justify-between gap-4">
            <div>
              <h1 className="text-3xl font-bold leading-tight">
                {story.title}
              </h1>
              <p className="text-stone-500 mt-1">
                by{" "}
                <span className="font-medium text-stone-700">
                  {story.author.name}
                </span>
              </p>
            </div>
            <span
              className={[
                "shrink-0 mt-1 text-xs font-medium px-2.5 py-1 rounded-full",
                story.status === "final"
                  ? "bg-emerald-100 text-emerald-700"
                  : "bg-amber-100 text-amber-700",
              ].join(" ")}
            >
              {story.status}
            </span>
          </div>

          {story.synopsis && (
            <p className="mt-4 text-stone-600 leading-relaxed">
              {story.synopsis}
            </p>
          )}
        </div>

        {/* Rating display */}
        {story.status === "final" && story.displayable_rating != null && (
          <div className="flex items-center gap-2 text-sm text-stone-500">
            <StarRating value={Math.round(story.displayable_rating)} readonly />
            <span>{story.displayable_rating.toFixed(1)} average</span>
          </div>
        )}

        {/* Reader controls */}
        {auth.user && !is_author && story.status === "final" && (
          <div className="flex flex-wrap items-center gap-4 py-4 border-y border-stone-100">
            <div className="flex items-center gap-2">
              <span className="text-sm text-stone-500">Rate:</span>
              <StarRating value={pendingRating} onChange={submitRating} />
            </div>
            <button
              onClick={() => toggleSave(true)}
              className="text-sm text-indigo-600 hover:underline"
            >
              + Save to list
            </button>
            {auth.user.id !== story.author.id && (
              <button
                onClick={followAuthor}
                className="text-sm text-stone-500 hover:text-stone-700"
              >
                Follow {story.author.name}
              </button>
            )}
          </div>
        )}

        {/* Author controls */}
        {is_author && (
          <div className="flex gap-3">
            <Link
              href={`/stories/${story.id}/edit`}
              className="text-sm bg-stone-100 hover:bg-stone-200 px-4 py-2 rounded-lg transition-colors"
            >
              Edit story
            </Link>
            <Link
              href={`/stories/${story.id}/chapters/new`}
              className="text-sm bg-indigo-600 text-white hover:bg-indigo-700 px-4 py-2 rounded-lg transition-colors"
            >
              + Add chapter
            </Link>
            <Link
              href={`/stories/${story.id}`}
              method="delete"
              as="button"
              className="text-sm text-red-500 hover:text-red-700 ml-auto"
              data-confirm="Delete this story and all its chapters?"
            >
              Delete
            </Link>
          </div>
        )}

        {/* Chapter list */}
        <section>
          <h2 className="text-lg font-semibold mb-3">
            {chapters.length} Chapter{chapters.length !== 1 ? "s" : ""}
          </h2>
          {chapters.length === 0 ? (
            <p className="text-stone-400 text-sm">No chapters yet.</p>
          ) : (
            <ol className="space-y-2">
              {chapters.map((chapter) => (
                <li key={chapter.id}>
                  <Link
                    href={`/stories/${story.id}/chapters/${chapter.id}`}
                    className="flex items-center justify-between rounded-lg border border-stone-200 bg-white px-4 py-3 hover:border-indigo-300 hover:bg-indigo-50 transition-colors"
                  >
                    <span className="font-medium">
                      {chapter.position + 1}. {chapter.title}
                    </span>
                    <span
                      className={[
                        "text-xs px-2 py-0.5 rounded-full",
                        chapter.status === "final"
                          ? "bg-emerald-100 text-emerald-600"
                          : "bg-amber-100 text-amber-600",
                      ].join(" ")}
                    >
                      {chapter.status}
                    </span>
                  </Link>
                </li>
              ))}
            </ol>
          )}
        </section>
      </div>
    </Layout>
  );
}
