; ============================================================================
; Function: sub_26664
; Address:  0x00026664 - 0x0002668F (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0x00016DA0 (sub_16D9E) [Code_Near_Call]
; ============================================================================

sub_26664:
  ; XREF IN: 0x00016DA0(Code_Near_Call)
  00026664  802004            mov     *AR1, *AR0
  00026667  AA33              mov     *AR1(short(#1)), AR2
  00026669  CA13              mov     AR2, *AR0(short(#1))
  0002666B  AA37              mov     *AR1(short(#3)), AR2
  0002666D  CA17              mov     AR2, *AR0(short(#3))
  0002666F  AA3B              mov     *AR1(short(#5)), AR2
  00026671  CA1B              mov     AR2, *AR0(short(#5))
  00026673  AA2D0008          mov     *AR1(#8), AR2
  00026677  CA0D0008          mov     AR2, *AR0(#8)
  0002667B  AA35              mov     *AR1(short(#2)), AR2
  0002667D  CA15              mov     AR2, *AR0(short(#2))
  0002667F  AA39              mov     *AR1(short(#4)), AR2
  00026681  CA19              mov     AR2, *AR0(short(#4))
  00026683  AA3D              mov     *AR1(short(#6)), AR2
  00026685  3D04              || mov #0, T0
  00026687  CA1D              mov     AR2, *AR0(short(#6))
  00026689  A93F              mov     *AR1(short(#7)), AR1
  0002668B  C91F              mov     AR1, *AR0(short(#7))
  0002668D  4804              ret
