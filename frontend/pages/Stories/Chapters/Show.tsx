import { useState, useRef } from "react";
import { Link, router } from "@inertiajs/react";
import Layout from "../../../components/Layout";
import type { InlineComment, StoryListItem, Chapter } from "../../../types";

type Props = {
  story: Pick<StoryListItem, "id" | "title" | "status">;
  chapter: Chapter;
  inline_comments: InlineComment[];
  is_author: boolean;
};

export default function ChaptersShow({
  story,
  chapter,
  inline_comments,
  is_author,
}: Props) {
  const [selectedAnchor, setSelectedAnchor] = useState<string | null>(null);
  const [commentBody, setCommentBody] = useState("");
  const commentInputRef = useRef<HTMLTextAreaElement>(null);

  // Group comments by paragraph anchor
  const commentsByAnchor = inline_comments.reduce<
    Record<string, InlineComment[]>
  >((acc, c) => {
    if (!acc[c.anchor]) acc[c.anchor] = [];
    acc[c.anchor].push(c);
    return acc;
  }, {});

  function handleParagraphClick(anchor: string) {
    if (is_author) return; // authors read comments, don't write them here
    setSelectedAnchor(anchor);
    setCommentBody("");
    setTimeout(() => commentInputRef.current?.focus(), 50);
  }

  function submitComment(e: React.FormEvent) {
    e.preventDefault();
    if (!selectedAnchor || !commentBody.trim()) return;
    router.post(
      `/stories/${story.id}/chapters/${chapter.id}/inline_comments`,
      { inline_comment: { anchor: selectedAnchor, body: commentBody } },
      {
        onSuccess: () => {
          setSelectedAnchor(null);
          setCommentBody("");
        },
      },
    );
  }

  function deleteComment(commentId: number) {
    router.delete(
      `/stories/${story.id}/chapters/${chapter.id}/inline_comments/${commentId}`,
    );
  }

  // Split chapter content into paragraphs
  const paragraphs = (chapter.content ?? "").split(/\n{2,}/).filter(Boolean);

  return (
    <Layout>
      <div className="space-y-6">
        {/* Breadcrumb */}
        <nav className="text-sm text-stone-400 flex items-center gap-1.5">
          <Link href={`/stories/${story.id}`} className="hover:text-stone-600">
            {story.title}
          </Link>
          <span>›</span>
          <span className="text-stone-600">{chapter.title}</span>
        </nav>

        <h1 className="text-2xl font-bold">
          {chapter.position + 1}. {chapter.title}
        </h1>

        {is_author && inline_comments.length > 0 && (
          <div className="rounded-lg bg-indigo-50 border border-indigo-200 px-4 py-3 text-sm text-indigo-700">
            {inline_comments.length} reader comment
            {inline_comments.length !== 1 ? "s" : ""} on this chapter
          </div>
        )}

        {is_author && (
          <div className="flex gap-3 text-sm">
            <Link
              href={`/stories/${story.id}/chapters/${chapter.id}/edit`}
              className="bg-stone-100 hover:bg-stone-200 px-3 py-1.5 rounded-lg transition-colors"
            >
              Edit chapter
            </Link>
            <Link
              href={`/stories/${story.id}/chapters/${chapter.id}`}
              method="delete"
              as="button"
              className="text-red-500 hover:text-red-700"
            >
              Delete
            </Link>
          </div>
        )}

        {/* Chapter content with clickable paragraphs */}
        <article className="prose prose-stone max-w-none">
          {paragraphs.map((para, i) => {
            const anchor = `p${i}`;
            const comments = commentsByAnchor[anchor] ?? [];
            const isSelected = selectedAnchor === anchor;

            return (
              <div key={anchor} className="relative group">
                <p
                  onClick={() => handleParagraphClick(anchor)}
                  className={[
                    "leading-relaxed cursor-pointer rounded px-1 -mx-1 transition-colors",
                    isSelected ? "bg-indigo-50" : "hover:bg-stone-50",
                    !is_author && story.status === "final"
                      ? "cursor-pointer"
                      : "cursor-default",
                  ].join(" ")}
                >
                  {para}
                </p>

                {/* Comment indicators */}
                {comments.length > 0 && (
                  <div className="mt-1 ml-1 space-y-1.5">
                    {comments.map((comment) => (
                      <div
                        key={comment.id}
                        className="text-xs rounded bg-amber-50 border border-amber-200 px-3 py-2 text-stone-600"
                      >
                        <span className="font-medium text-stone-700">
                          {comment.user.name}
                        </span>
                        {" · "}
                        {comment.body}
                        {!is_author && (
                          <button
                            onClick={() => deleteComment(comment.id)}
                            className="ml-2 text-red-400 hover:text-red-600"
                          >
                            ✕
                          </button>
                        )}
                      </div>
                    ))}
                  </div>
                )}

                {/* Inline comment form */}
                {isSelected && !is_author && (
                  <form onSubmit={submitComment} className="mt-2 ml-1">
                    <textarea
                      ref={commentInputRef}
                      value={commentBody}
                      onChange={(e) => setCommentBody(e.target.value)}
                      placeholder="Leave a comment on this paragraph…"
                      rows={2}
                      className="w-full text-sm rounded-lg border border-indigo-300 px-3 py-2 focus:outline-none focus:ring-2 focus:ring-indigo-500 resize-none"
                    />
                    <div className="flex gap-2 mt-1.5">
                      <button
                        type="submit"
                        className="text-xs bg-indigo-600 text-white px-3 py-1.5 rounded-md hover:bg-indigo-700"
                      >
                        Add comment
                      </button>
                      <button
                        type="button"
                        onClick={() => setSelectedAnchor(null)}
                        className="text-xs text-stone-400 hover:text-stone-600"
                      >
                        Cancel
                      </button>
                    </div>
                  </form>
                )}
              </div>
            );
          })}
        </article>

        {/* Chapter navigation */}
        <div className="pt-6 border-t border-stone-100 flex justify-between text-sm">
          <Link
            href={`/stories/${story.id}`}
            className="text-stone-500 hover:text-stone-700"
          >
            ← Back to story
          </Link>
        </div>
      </div>
    </Layout>
  );
}
