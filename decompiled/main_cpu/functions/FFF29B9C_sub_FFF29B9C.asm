; ============================================================================
; Function: sub_FFF29B9C
; Address:  0xFFF29B9C - 0xFFF29BAE (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0D086 (sub_FFF0D035) [Code_Near_Call]
;   <- 0xFFF0D8F1 (sub_FFF0D8E7) [Code_Near_Call]
;   <- 0xFFF29BD3 (sub_FFF29BAE) [Code_Near_Call]
; ============================================================================

sub_FFF29B9C:
  ; XREF IN: 0xFFF0D086(Code_Near_Call), 0xFFF0D8F1(Code_Near_Call), 0xFFF29BD3(Code_Near_Call)
  FFF29B9C  FB421AAF0000      mov.l   #byte_AF1A, r4  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29BA2  6635              mov.l   #3, r5
  FFF29BA4  F446              btst    #6, [r4].b
  FFF29BA6  15                beq.s   loc_FFF29BAB  ; XREF OUT: 0xFFF29BAB:loc_FFF29BAB
  FFF29BA7  B04D              movu.b  1[r4], r5
  FFF29BA9  6865              shlr    #6, r5
loc_FFF29BAB:
  ; XREF IN: 0xFFF29BA6(Code_Near_Jump)
  FFF29BAB  5B51              movu.b  r5, r1
  FFF29BAD  02                rts
