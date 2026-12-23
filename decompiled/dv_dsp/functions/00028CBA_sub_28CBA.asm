; ============================================================================
; Function: sub_28CBA
; Address:  0x00028CBA - 0x00028CF4 (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0x00016CF7 (sub_16CF5) [Code_Near_Call]
; ============================================================================

sub_28CBA:
  ; XREF IN: 0x00016CF7(Code_Near_Call)
  00028CBA  AA21              mov     *AR1, AR2
  00028CBC  CA0D0308          mov     AR2, *AR0(#308h)
  00028CC0  AA33              mov     *AR1(short(#1)), AR2
  00028CC2  CA0D0309          mov     AR2, *AR0(#309h)
  00028CC6  AA37              mov     *AR1(short(#3)), AR2
  00028CC8  CA0D030B          mov     AR2, *AR0(#30Bh)
  00028CCC  AA3B              mov     *AR1(short(#5)), AR2
  00028CCE  CA0D030D          mov     AR2, *AR0(#30Dh)
  00028CD2  AA2D0008          mov     *AR1(#8), AR2
  00028CD6  CA0D0310          mov     AR2, *AR0(#310h)
  00028CDA  AA35              mov     *AR1(short(#2)), AR2
  00028CDC  CA0D030A          mov     AR2, *AR0(#30Ah)
  00028CE0  AA39              mov     *AR1(short(#4)), AR2
  00028CE2  CA0D030C          mov     AR2, *AR0(#30Ch)
  00028CE6  AA3D              mov     *AR1(short(#6)), AR2
  00028CE8  CA0D030E          mov     AR2, *AR0(#30Eh)
  00028CEC  A93F              mov     *AR1(short(#7)), AR1
  00028CEE  C90D030F          mov     AR1, *AR0(#30Fh)
  00028CF2  4804              ret
