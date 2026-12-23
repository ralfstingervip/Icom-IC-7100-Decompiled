; ============================================================================
; Function: sub_FFF396AC
; Address:  0xFFF396AC - 0xFFF396C9 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD47 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF396AC:
  ; XREF IN: 0xFFF1BD47(Code_Near_Call)
  FFF396AC  FB421AD90000      mov.l   #byte_D91A, r4  ; XREF OUT: 0x0000D91A:byte_D91A
  FFF396B2  F84400            mov.b   #0, [r4]
  FFF396B5  FB429A360000      mov.l   #byte_369A, r4  ; XREF OUT: 0x0000369A:byte_369A
  FFF396BB  F84519            mov.w   #19h, [r4]
  FFF396BE  FB42A6360000      mov.l   #byte_36A6, r4  ; XREF OUT: 0x000036A6:byte_36A6
  FFF396C4  F8490002          mov.w   #200h, [r4]
  FFF396C8  02                rts
