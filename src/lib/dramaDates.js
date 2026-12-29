export const getLocalDateString = (date = new Date()) => {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
};

const getDramaWatchDate = (drama) =>
  drama.completed_at || drama.year_watched;

export const getDramaWatchYear = (drama) => {
  const date = getDramaWatchDate(drama) || drama.year_released;
  const match = String(date ?? "").match(/^(\d{4})/);
  return match?.[1] || "";
};

export const getDramaWatchDateSortKey = (drama) => {
  const match = String(getDramaWatchDate(drama) ?? "").match(
    /^(\d{4})(?:-(\d{1,2})(?:-(\d{1,2}))?)?$/
  );
  if (!match) return "";

  const [, year, month = "1", day = "1"] = match;
  return `${year}-${month.padStart(2, "0")}-${day.padStart(2, "0")}`;
};
