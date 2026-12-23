; ============================================================================
; Function: sub_FFF2B194
; Address:  0xFFF2B194 - 0xFFF2B1CD (size=57 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF2071B (sub_FFF2070A) [Code_Near_Call]
;   <- 0xFFF25479 (sub_FFF253DE) [Code_Near_Call]
;   <- 0xFFF26593 (sub_FFF2652E) [Code_Near_Call]
;   <- 0xFFF270F1 (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF2CDD0 (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF3BBF0 (sub_FFF3BBE4) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
; ============================================================================

sub_FFF2B194:
  ; XREF IN: 0xFFF2071B(Code_Near_Call), 0xFFF25479(Code_Near_Call), 0xFFF26593(Code_Near_Call), 0xFFF270F1(Code_Near_Call), 0xFFF2CDD0(Code_Near_Call), 0xFFF3BBF0(Code_Near_Call)
  FFF2B194  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2B19A  59544B            movu.b  4Bh[r5], r4
  FFF2B19D  F5574A            btst    #7, 4Ah[r5].b
  FFF2B1A0  202A              beq.b   loc_FFF2B1CA  ; XREF OUT: 0xFFF2B1CA:loc_FFF2B1CA
  FFF2B1A2  FB5224BB0000      mov.l   #byte_BB24, r5  ; XREF OUT: 0x0000BB24:byte_BB24
  FFF2B1A8  EC51              mov.l   [r5], r1
  FFF2B1AA  052B4301          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF2B1AE  6121              cmp     #2, r1
  FFF2B1B0  210F              bne.b   loc_FFF2B1BF  ; XREF OUT: 0xFFF2B1BF:loc_FFF2B1BF
  FFF2B1B2  FB4221BB0000      mov.l   #byte_BB21, r4  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF2B1B8  B04D              movu.b  1[r4], r5
  FFF2B1BA  71546C            add     #6Ch, r5, r4 ; 'l'
  FFF2B1BD  2E0D              bra.b   loc_FFF2B1CA  ; XREF OUT: 0xFFF2B1CA:loc_FFF2B1CA
loc_FFF2B1BF:
  ; XREF IN: 0xFFF2B1B0(Code_Near_Jump)
  FFF2B1BF  FB5221BB0000      mov.l   #byte_BB21, r5  ; XREF OUT: 0x0000BB21:byte_BB21
  FFF2B1C5  5854              movu.b  [r5], r4
  FFF2B1C7  71446A            add     #6Ah, r4, r4 ; 'j'
loc_FFF2B1CA:
  ; XREF IN: 0xFFF2B1A0(Code_Near_Jump), 0xFFF2B1BD(Code_Near_Jump)
  FFF2B1CA  5B41              movu.b  r4, r1
  FFF2B1CC  02                rts
