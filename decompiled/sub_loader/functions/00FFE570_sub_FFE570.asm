; ============================================================================
; Function: sub_FFE570
; Address:  0x00FFE570 - 0x00FFE580 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE472 (sub_FFE458) [Code_Near_Call]
; ============================================================================

sub_FFE570:
  ; XREF IN: 0x00FFE472(Code_Near_Call)
  00FFE570  6DF2              push.w  r2
  00FFE572  79024141          mov.w   #0x4141, r2
  00FFE576  6982              mov.w   r2, @er0
  00FFE578  6989              mov.w   e1, @er0
  00FFE57A  6981              mov.w   r1, @er0
  00FFE57C  6D72              pop.w   r2
  00FFE57E  5470              rts
