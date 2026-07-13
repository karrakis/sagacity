import { Link } from "@inertiajs/react";
import type { StoryListItem } from "../types";
import StarRating from "./StarRating";

type Props = {
  story: StoryListItem;
  showAuthor?: boolean;
};

export default function StoryCard({ story, showAuthor = true }: Props) {
  return (
    <article className="rounded-xl border border-stone-200 bg-white p-5 hover:shadow-sm transition-shadow">
      <div className="flex items-start justify-between gap-3">
        <div className="min-w-0">
          <Link
            href={`/stories/${story.id}`}
            className="text-lg font-semibold text-stone-900 hover:text-indigo-700 leading-snug"
          >
            {story.title}
          </Link>
          {showAuthor && (
            <p className="text-sm text-stone-500 mt-0.5">
              by {story.author.name}
            </p>
          )}
        </div>
        <span
          className={[
            "shrink-0 text-xs font-medium px-2 py-0.5 rounded-full",
            story.status === "final"
              ? "bg-emerald-100 text-emerald-700"
              : "bg-amber-100 text-amber-700",
          ].join(" ")}
        >
          {story.status}
        </span>
      </div>

      {story.synopsis && (
        <p className="mt-2 text-sm text-stone-600 line-clamp-3">
          {story.synopsis}
        </p>
      )}

      <div className="mt-3 flex items-center gap-4 text-xs text-stone-400">
        <span>
          {story.chapter_count} chapter{story.chapter_count !== 1 ? "s" : ""}
        </span>
        {story.displayable_rating != null && (
          <div className="flex items-center gap-1">
            <StarRating value={Math.round(story.displayable_rating)} readonly />
            <span>{story.displayable_rating.toFixed(1)}</span>
          </div>
        )}
      </div>
    </article>
  );
}
