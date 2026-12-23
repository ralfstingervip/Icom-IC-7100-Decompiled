; ============================================================================
; Function: sub_FFF2103B
; Address:  0xFFF2103B - 0xFFF21066 (size=43 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF0F4CB (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0F591 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0F79E (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0FA55 (sub_FFF0FA48) [Code_Near_Call]
;   <- 0xFFF10416 (sub_FFF103F4) [Code_Near_Call]
;   <- 0xFFF10493 (sub_FFF10487) [Code_Near_Call]
;   <- 0xFFF1088E (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1090D (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1C339 (sub_FFF1C305) [Code_Near_Call]
;   <- 0xFFF1DB9E (sub_FFF1DA7C) [Code_Near_Call]
;   <- 0xFFF1E17D (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E1E7 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E2FF (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF24352 (sub_FFF2433E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF36ECD (sub_FFF36ECD) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
; ============================================================================

sub_FFF2103B:
  ; XREF IN: 0xFFF0F4CB(Code_Near_Call), 0xFFF0F591(Code_Near_Call), 0xFFF0F79E(Code_Near_Call), 0xFFF0FA55(Code_Near_Call), 0xFFF10416(Code_Near_Call), 0xFFF10493(Code_Near_Call), 0xFFF1088E(Code_Near_Call), 0xFFF1090D(Code_Near_Call), ... (+6)
  FFF2103B  7EA6              push.l  r6
  FFF2103D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21043  F443              btst    #3, [r4].b
  FFF21045  FCDB52            scgeu.l r5
  FFF21048  EF56              mov.l   r5, r6
  FFF2104A  B94D              movu.w  0Ah[r4], r5
  FFF2104C  755524            cmp     #24h, r5 ; '$'
  FFF2104F  2A10              bgt.b   loc_FFF2105F  ; XREF OUT: 0xFFF2105F:loc_FFF2105F
  FFF21051  057C5E01          bsr.a   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF21055  6101              cmp     #0, r1
  FFF21057  18                bne.s   loc_FFF2105F  ; XREF OUT: 0xFFF2105F:loc_FFF2105F
  FFF21058  0568FEFE          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF2105C  6101              cmp     #0, r1
  FFF2105E  13                beq.s   loc_FFF21061  ; XREF OUT: 0xFFF21061:loc_FFF21061
loc_FFF2105F:
  ; XREF IN: 0xFFF2104F(Code_Near_Jump), 0xFFF21057(Code_Near_Jump)
  FFF2105F  6606              mov.l   #0, r6
loc_FFF21061:
  ; XREF IN: 0xFFF2105E(Code_Near_Jump)
  FFF21061  5B61              movu.b  r6, r1
  FFF21063  3F6601            rtsd    #4, r6-r6
