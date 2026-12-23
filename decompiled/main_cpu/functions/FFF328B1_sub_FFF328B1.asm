; ============================================================================
; Function: sub_FFF328B1
; Address:  0xFFF328B1 - 0xFFF328D1 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F4C6 (sub_FFF2F3DC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3278B (sub_FFF3278B) [Code_Near_Jump]
; ============================================================================

sub_FFF328B1:
  ; XREF IN: 0xFFF2F4C6(Code_Near_Call)
  FFF328B1  7EA6              push.l  r6
  FFF328B3  5B23              movu.b  r2, r3
  FFF328B5  754220            mov.l   #20h, r2 ; ' '
  FFF328B8  EF16              mov.l   r1, r6
  FFF328BA  7F88              sstr.b
  FFF328BC  FB32185BF8FF      mov.l   #unk_FFF85B18, r3  ; XREF OUT: 0xFFF85B18:unk_FFF85B18
  FFF328C2  FB2255C30000      mov.l   #byte_C355, r2  ; XREF OUT: 0x0000C355:byte_C355
  FFF328C8  6664              mov.l   #6, r4
  FFF328CA  EF61              mov.l   r6, r1
  FFF328CC  7EB6              pop     r6
  FFF328CE  38BDFE            bra.w   sub_FFF3278B  ; XREF OUT: 0xFFF3278B:sub_FFF3278B
