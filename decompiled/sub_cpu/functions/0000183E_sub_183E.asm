; ============================================================================
; Function: sub_183E
; Address:  0x0000183E - 0x00001870 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x00001820 (sub_17EC) [Code_Near_Call]
; Callees (1):
;   -> 0x00FFDFBE (unknown) [Code_Near_Call]
; ============================================================================

sub_183E:
  ; XREF IN: 0x00001820(Code_Near_Call)
  0000183E  01006DF2          push.l  er2
  00001842  0F82              mov.l   er0, er2
loc_1844:
  ; XREF IN: 0x00001868(Code_Near_Jump)
  00001844  6E290002          mov.b   @(2:16,er2), r1l
  00001848  4720              beq     loc_186A:8  ; XREF OUT: 0x0000186A:loc_186A
  0000184A  6920              mov.w   @er2, r0
  0000184C  1770              extu.l  er0
  0000184E  5EFFDFBE          jsr     unk_FFDFBE:24  ; XREF OUT: 0x00FFDFBE:unk_FFDFBE
  00001852  0C88              mov.b   r0l, r0l
  00001854  4714              beq     loc_186A:8  ; XREF OUT: 0x0000186A:loc_186A
  00001856  A801              cmp.b   #1, r0l
  00001858  4608              bne     loc_1862:8  ; XREF OUT: 0x00001862:loc_1862
  0000185A  6E290002          mov.b   @(2:16,er2), r1l
  0000185E  1A09              dec.b   r1l
  00001860  4002              bra     loc_1864:8  ; XREF OUT: 0x00001864:loc_1864
loc_1862:
  ; XREF IN: 0x00001858(Code_Near_Jump)
  00001862  1899              sub.b   r1l, r1l
loc_1864:
  ; XREF IN: 0x00001860(Code_Near_Jump)
  00001864  6EA90002          mov.b   r1l, @(2:16,er2)
  00001868  40DA              bra     loc_1844:8  ; XREF OUT: 0x00001844:loc_1844
loc_186A:
  ; XREF IN: 0x00001848(Code_Near_Jump), 0x00001854(Code_Near_Jump)
  0000186A  01006D72          pop.l   er2
  0000186E  5470              rts
