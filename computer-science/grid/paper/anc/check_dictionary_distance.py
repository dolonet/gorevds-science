"""Compare minimum disagreement with all dictionaries of whole figures (Appendix B)."""
from itertools import product


def translation_classes(shape):
    points = list(product(*(range(n) for n in shape)))
    by_shape = {}
    for mask in range(1, 1 << len(points)):
        support = [p for i, p in enumerate(points) if mask & (1 << i)]
        low = tuple(map(min, zip(*support)))
        normalized = tuple(tuple(a - b for a, b in zip(p, low)) for p in support)
        by_shape[normalized] = by_shape.get(normalized, 0) | (1 << mask)
    return list(by_shape.values())


def verify(shape):
    classes = translation_classes(shape)
    dictionaries = [(0, 0)]
    for mask in classes:
        dictionaries += [(table | mask, size + 1) for table, size in dictionaries]
    n = 1 + sum(mask.bit_count() for mask in classes)
    for table in range(1 << n):
        direct = [n] * (len(classes) + 1)
        for candidate, size in dictionaries:
            cost = (candidate ^ table).bit_count()
            if cost < direct[size]:
                direct[size] = cost
        gain = sorted((max(0, 2 * (table & m).bit_count() - m.bit_count())
                       for m in classes), reverse=True)
        for r in range(len(direct)):
            if r:
                direct[r] = min(direct[r], direct[r - 1])
            formula = table.bit_count() - sum(gain[:r])
            if formula != direct[r]:
                raise AssertionError((shape, table, r, direct[r], formula))
        unlimited = (table & 1) + sum(min((table & m).bit_count(),
                                         (~table & m).bit_count()) for m in classes)
        if unlimited != direct[-1]:
            raise AssertionError((shape, table, direct[-1], unlimited))
    print(shape, "functions:", 1 << n, "dictionary size limits:", len(direct))


if __name__ == "__main__":
    for shape in [(1,), (2,), (3,), (4,), (2, 2)]:
        verify(shape)
