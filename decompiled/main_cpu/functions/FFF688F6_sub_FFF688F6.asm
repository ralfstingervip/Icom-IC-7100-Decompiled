; ============================================================================
; Function: sub_FFF688F6
; Address:  0xFFF688F6 - 0xFFF6891B (size=37 bytes, chunks=1)
; Callers (27):
;   <- 0xFFF14353 (sub_FFF14307) [Code_Near_Call]
;   <- 0xFFF1CDDE (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF21A9B (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF2232D (sub_FFF222FA) [Code_Near_Call]
;   <- 0xFFF223D3 (sub_FFF2237E) [Code_Near_Call]
;   <- 0xFFF22F08 (sub_FFF22F08) [Code_Near_Call]
;   <- 0xFFF28D35 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF29013 (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF2A945 (sub_FFF2A90F) [Code_Near_Call]
;   <- 0xFFF2AA77 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AC3E (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2ACA4 (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF2AD26 (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD62 (sub_FFF2AD40) [Code_Near_Call]
;   <- 0xFFF2ADC8 (sub_FFF2AD84) [Code_Near_Call]
;   <- 0xFFF39DD6 (sub_FFF39D9D) [Code_Near_Call]
;   <- 0xFFF3C1EC (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF3EBD7 (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3F01E (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF42735 (sub_FFF42629) [Code_Near_Call]
;   <- 0xFFF4363C (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF44667 (sub_FFF44643) [Code_Near_Call]
;   <- 0xFFF6893D (sub_FFF6891B) [Code_Near_Call]
;   <- 0xFFF68993 (sub_FFF68976) [Code_Near_Call]
;   <- 0xFFF689D9 (sub_FFF68976) [Code_Near_Call]
;   <- 0xFFF68A6D (sub_FFF68976) [Code_Near_Call]
;   <- 0xFFF68BAE (sub_FFF68B7F) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Call]
; ============================================================================

sub_FFF688F6:
  ; XREF IN: 0xFFF14353(Code_Near_Call), 0xFFF1CDDE(Code_Near_Call), 0xFFF21A9B(Code_Near_Call), 0xFFF2232D(Code_Near_Call), 0xFFF223D3(Code_Near_Call), 0xFFF22F08(Code_Near_Call), 0xFFF28D35(Code_Near_Call), 0xFFF29013(Code_Near_Call), ... (+19)
  FFF688F6  FB42481C0100      mov.l   #byte_11C48, r4  ; XREF OUT: 0x00011C48:byte_11C48
  FFF688FC  5845              movu.b  [r4], r5
  FFF688FE  6105              cmp     #0, r5
  FFF68900  201A              beq.b   loc_FFF6891A  ; XREF OUT: 0xFFF6891A:loc_FFF6891A
  FFF68902  6605              mov.l   #0, r5
  FFF68904  C345              mov.b   r5, [r4]
  FFF68906  FB42491C0100      mov.l   #byte_11C49, r4  ; XREF OUT: 0x00011C49:byte_11C49
  FFF6890C  C345              mov.b   r5, [r4]
  FFF6890E  05A7D8FF          bsr.a   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
  FFF68912  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF68918  F054              bset    #4, [r5].b
loc_FFF6891A:
  ; XREF IN: 0xFFF68900(Code_Near_Jump)
  FFF6891A  02                rts
