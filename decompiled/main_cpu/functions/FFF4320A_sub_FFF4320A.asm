; ============================================================================
; Function: sub_FFF4320A
; Address:  0xFFF4320A - 0xFFF43222 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF43230 (sub_FFF43222) [Code_Near_Call]
;   <- 0xFFF43249 (sub_FFF43222) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB13 (sub_FFF1AB13) [Code_Near_Call]
; ============================================================================

sub_FFF4320A:
  ; XREF IN: 0xFFF43230(Code_Near_Call), 0xFFF43249(Code_Near_Call)
  FFF4320A  6614              mov.l   #1, r4
  FFF4320C  EF23              mov.l   r2, r3
  FFF4320E  7EA4              push.l  r4
  FFF43210  7EA4              push.l  r4
  FFF43212  FB2230D1F8FF      mov.l   #unk_FFF8D130, r2  ; XREF OUT: 0xFFF8D130:unk_FFF8D130
  FFF43218  5B11              movu.b  r1, r1
  FFF4321A  6634              mov.l   #3, r4
  FFF4321C  05F778FD          bsr.a   sub_FFF1AB13  ; XREF OUT: 0xFFF1AB13:sub_FFF1AB13
  FFF43220  6702              rtsd    #2
