; ============================================================================
; Function: sub_FFF2C3FB
; Address:  0xFFF2C3FB - 0xFFF2C42E (size=51 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1FB3B (sub_FFF1FB33) [Code_Near_Call]
;   <- 0xFFF1FB5B (sub_FFF1FB53) [Code_Near_Call]
;   <- 0xFFF1FB92 (sub_FFF1FB8A) [Code_Near_Call]
; ============================================================================

sub_FFF2C3FB:
  ; XREF IN: 0xFFF1FB3B(Code_Near_Call), 0xFFF1FB5B(Code_Near_Call), 0xFFF1FB92(Code_Near_Call)
  FFF2C3FB  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C401  5C35              movu.w  [r3], r5
  FFF2C403  FB42341DF8FF      mov.l   #unk_FFF81D34, r4  ; XREF OUT: 0xFFF81D34:unk_FFF81D34
  FFF2C409  6C55              shll    #5, r5
  FFF2C40B  FEC545            movu.b  [r5, r4], r5
  FFF2C40E  5B1F              movu.b  r1, r15
  FFF2C410  6601              mov.l   #0, r1
  FFF2C412  475F              cmp     r5, r15
  FFF2C414  2819              bge.b   loc_FFF2C42D  ; XREF OUT: 0xFFF2C42D:loc_FFF2C42D
  FFF2C416  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF2C41C  06C44F            cmp     [r4].uw, r15
  FFF2C41F  200E              beq.b   loc_FFF2C42D  ; XREF OUT: 0xFFF2C42D:loc_FFF2C42D
  FFF2C421  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2C427  F054              bset    #4, [r5].b
  FFF2C429  D34F              mov.w   r15, [r4]
  FFF2C42B  6611              mov.l   #1, r1
loc_FFF2C42D:
  ; XREF IN: 0xFFF2C414(Code_Near_Jump), 0xFFF2C41F(Code_Near_Jump)
  FFF2C42D  02                rts
