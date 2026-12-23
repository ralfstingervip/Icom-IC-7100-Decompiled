; ============================================================================
; Function: sub_FFF1ACD2
; Address:  0xFFF1ACD2 - 0xFFF1AD00 (size=46 bytes, chunks=1)
; Callers (56):
;   <- 0xFFF05EA6 (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF0678E (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF0D18B (sub_FFF0D0C7) [Code_Near_Call]
;   <- 0xFFF0D2A6 (sub_FFF0D1AF) [Code_Near_Call]
;   <- 0xFFF0D2DE (sub_FFF0D2C4) [Code_Near_Call]
;   <- 0xFFF0DB13 (sub_FFF0DA4A) [Code_Near_Call]
;   <- 0xFFF0E313 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF1B4C8 (sub_FFF1B4B4) [Code_Near_Call]
;   <- 0xFFF261B1 (sub_FFF26196) [Code_Near_Call]
;   <- 0xFFF2F95E (sub_FFF2F945) [Code_Near_Call]
;   <- 0xFFF2F96D (sub_FFF2F945) [Code_Near_Call]
;   <- 0xFFF2F97D (sub_FFF2F945) [Code_Near_Jump]
;   <- 0xFFF2F991 (sub_FFF2F981) [Code_Near_Call]
;   <- 0xFFF2F9AB (sub_FFF2F981) [Code_Near_Call]
;   <- 0xFFF2F9BE (sub_FFF2F981) [Code_Near_Call]
;   <- 0xFFF2FB73 (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF2FC09 (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF2FC53 (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF2FCFE (sub_FFF2FCD7) [Code_Near_Call]
;   <- 0xFFF2FDB1 (sub_FFF2FD51) [Code_Near_Call]
;   <- 0xFFF2FEC1 (sub_FFF2FE66) [Code_Near_Call]
;   <- 0xFFF3000E (sub_FFF2FFAD) [Code_Near_Call]
;   <- 0xFFF3002D (sub_FFF2FFAD) [Code_Near_Call]
;   <- 0xFFF30044 (sub_FFF2FFAD) [Code_Near_Call]
;   <- 0xFFF308A3 (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF308B2 (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF30A15 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30A76 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30FAD (sub_FFF30F8C) [Code_Near_Call]
;   <- 0xFFF30FD6 (sub_FFF30F8C) [Code_Near_Call]
;   <- 0xFFF31016 (sub_FFF30FF1) [Code_Near_Call]
;   <- 0xFFF32DD5 (sub_FFF32C92) [Code_Near_Call]
;   <- 0xFFF331CF (sub_FFF331AB) [Code_Near_Call]
;   <- 0xFFF33339 (sub_FFF3324E) [Code_Near_Call]
;   <- 0xFFF33F00 (sub_FFF33EE9) [Code_Near_Call]
;   <- 0xFFF33F8F (sub_FFF33F63) [Code_Near_Call]
;   <- 0xFFF4A3DF (sub_FFF4A2C6) [Code_Near_Call]
;   <- 0xFFF4AE46 (sub_FFF4AE0A) [Code_Near_Call]
;   <- 0xFFF4AF76 (sub_FFF4AF54) [Code_Near_Call]
;   <- 0xFFF4B313 (sub_FFF4B2A8) [Code_Near_Call]
;   <- 0xFFF5F423 (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF620EA (sub_FFF620A7) [Code_Near_Call]
;   <- 0xFFF64E4E (sub_FFF64E34) [Code_Near_Call]
;   <- 0xFFF64E59 (sub_FFF64E34) [Code_Near_Call]
;   <- 0xFFF64E81 (sub_FFF64E63) [Code_Near_Call]
;   <- 0xFFF64EBA (sub_FFF64E96) [Code_Near_Call]
;   <- 0xFFF64ECD (sub_FFF64E96) [Code_Near_Call]
;   <- 0xFFF64EFD (sub_FFF64ED7) [Code_Near_Call]
;   <- 0xFFF64F10 (sub_FFF64ED7) [Code_Near_Call]
;   <- 0xFFF6C10B (sub_FFF6C0D4) [Code_Near_Call]
;   ... (6 more callers)
; ============================================================================

sub_FFF1ACD2:
  ; XREF IN: 0xFFF05EA6(Code_Near_Call), 0xFFF0678E(Code_Near_Call), 0xFFF0D18B(Code_Near_Call), 0xFFF0D2A6(Code_Near_Call), 0xFFF0D2DE(Code_Near_Call), 0xFFF0DB13(Code_Near_Call), 0xFFF0E313(Code_Near_Call), 0xFFF1B4C8(Code_Near_Call), ... (+48)
  FFF1ACD2  FDC13F            shll    #1, r3, r15
  FFF1ACD5  6603              mov.l   #0, r3
  FFF1ACD7  2E24              bra.b   loc_FFF1ACFB  ; XREF OUT: 0xFFF1ACFB:loc_FFF1ACFB
loc_FFF1ACD9:
  ; XREF IN: 0xFFF1ACFD(Code_Near_Jump)
  FFF1ACD9  5825              movu.b  [r2], r5
  FFF1ACDB  7C03              btst    #0, r3
  FFF1ACDD  16                beq.s   loc_FFF1ACE3  ; XREF OUT: 0xFFF1ACE3:loc_FFF1ACE3
  FFF1ACDE  64F5              and     #0Fh, r5
  FFF1ACE0  6212              add     #1, r2
  FFF1ACE2  0F                bra.s   loc_FFF1ACE9  ; XREF OUT: 0xFFF1ACE9:loc_FFF1ACE9
loc_FFF1ACE3:
  ; XREF IN: 0xFFF1ACDD(Code_Near_Jump)
  FFF1ACE3  7625F000          and     #0F0h, r5
  FFF1ACE7  6A45              shar    #4, r5
loc_FFF1ACE9:
  ; XREF IN: 0xFFF1ACE2(Code_Near_Jump)
  FFF1ACE9  5B54              movu.b  r5, r4
  FFF1ACEB  714537            add     #37h, r4, r5 ; '7'
  FFF1ACEE  61A4              cmp     #0Ah, r4
  FFF1ACF0  2805              bge.b   loc_FFF1ACF5  ; XREF OUT: 0xFFF1ACF5:loc_FFF1ACF5
  FFF1ACF2  714530            add     #30h, r4, r5 ; '0'
loc_FFF1ACF5:
  ; XREF IN: 0xFFF1ACF0(Code_Near_Jump)
  FFF1ACF5  C315              mov.b   r5, [r1]
  FFF1ACF7  6211              add     #1, r1
  FFF1ACF9  6213              add     #1, r3
loc_FFF1ACFB:
  ; XREF IN: 0xFFF1ACD7(Code_Near_Jump)
  FFF1ACFB  47F3              cmp     r15, r3
  FFF1ACFD  29DC              blt.b   loc_FFF1ACD9  ; XREF OUT: 0xFFF1ACD9:loc_FFF1ACD9
  FFF1ACFF  02                rts
