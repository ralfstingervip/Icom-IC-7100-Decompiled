; ============================================================================
; Function: sub_FFF5A5F7
; Address:  0xFFF5A5F7 - 0xFFF5A60F (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF56CB2 (sub_FFF56CAC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5A839 (sub_FFF5A839) [Code_Near_Call]
; ============================================================================

sub_FFF5A5F7:
  ; XREF IN: 0xFFF56CB2(Code_Near_Call)
  FFF5A5F7  7EA6              push.l  r6
  FFF5A5F9  EF16              mov.l   r1, r6
  FFF5A5FB  6611              mov.l   #1, r1
  FFF5A5FD  393C02            bsr.w   sub_FFF5A839  ; XREF OUT: 0xFFF5A839:sub_FFF5A839
  FFF5A600  FB1299FB0000      mov.l   #byte_FB99, r1  ; XREF OUT: 0x0000FB99:byte_FB99
  FFF5A606  6683              mov.l   #8, r3
  FFF5A608  EF62              mov.l   r6, r2
  FFF5A60A  7F8F              smovf
  FFF5A60C  3F6601            rtsd    #4, r6-r6
