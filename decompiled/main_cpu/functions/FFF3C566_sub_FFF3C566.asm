; ============================================================================
; Function: sub_FFF3C566
; Address:  0xFFF3C566 - 0xFFF3C582 (size=28 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF07F39 (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF0A36C (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF21AB3 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF22335 (sub_FFF222FA) [Code_Near_Call]
;   <- 0xFFF223DB (sub_FFF2237E) [Code_Near_Call]
;   <- 0xFFF2A928 (sub_FFF2A90F) [Code_Near_Call]
;   <- 0xFFF2AA7F (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AC46 (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2ACAC (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF2AD2E (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD6A (sub_FFF2AD40) [Code_Near_Call]
;   <- 0xFFF2ADD0 (sub_FFF2AD84) [Code_Near_Call]
;   <- 0xFFF3E919 (sub_FFF3E8D8) [Code_Near_Call]
;   <- 0xFFF3EBDF (sub_FFF3EB9F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF3C566:
  ; XREF IN: 0xFFF07F39(Code_Near_Call), 0xFFF0A36C(Code_Near_Call), 0xFFF21AB3(Code_Near_Call), 0xFFF22335(Code_Near_Call), 0xFFF223DB(Code_Near_Call), 0xFFF2A928(Code_Near_Call), 0xFFF2AA7F(Code_Near_Call), 0xFFF2AC46(Code_Near_Call), ... (+6)
  FFF3C566  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C56C  B94D              movu.w  0Ah[r4], r5
  FFF3C56E  7555BB            cmp     #-45h, r5
  FFF3C571  11                beq.s   loc_FFF3C57A  ; XREF OUT: 0xFFF3C57A:loc_FFF3C57A
  FFF3C572  7555BC            cmp     #-44h, r5
  FFF3C575  15                beq.s   loc_FFF3C57A  ; XREF OUT: 0xFFF3C57A:loc_FFF3C57A
  FFF3C576  7555BD            cmp     #-43h, r5
  FFF3C579  18                bne.s   loc_FFF3C581  ; XREF OUT: 0xFFF3C581:loc_FFF3C581
loc_FFF3C57A:
  ; XREF IN: 0xFFF3C571(Code_Near_Jump), 0xFFF3C575(Code_Near_Jump)
  FFF3C57A  05D44AFD          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF3C57E  38F1F9            bra.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C581:
  ; XREF IN: 0xFFF3C579(Code_Near_Jump)
  FFF3C581  02                rts
