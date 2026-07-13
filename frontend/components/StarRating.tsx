type Props = {
  value: number | null;
  onChange?: (value: number) => void;
  readonly?: boolean;
};

export default function StarRating({
  value,
  onChange,
  readonly = false,
}: Props) {
  return (
    <div className="flex items-center gap-0.5">
      {[1, 2, 3, 4, 5].map((star) => (
        <button
          key={star}
          type="button"
          disabled={readonly || !onChange}
          onClick={() => onChange?.(star)}
          className={[
            "text-2xl leading-none transition-colors",
            readonly ? "cursor-default" : "cursor-pointer hover:scale-110",
            (value ?? 0) >= star ? "text-amber-400" : "text-stone-300",
          ].join(" ")}
          aria-label={`Rate ${star} star${star !== 1 ? "s" : ""}`}
        >
          ★
        </button>
      ))}
    </div>
  );
}
