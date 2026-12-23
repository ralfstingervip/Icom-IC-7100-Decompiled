; ============================================================================
; Function: sub_FFF7BAA9
; Address:  0xFFF7BAA9 - 0xFFF7BB04 (size=91 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF5413D (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5414D (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5440A (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF7AFD4 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B4FE (sub_FFF7B4D3) [Code_Near_Call]
;   <- 0xFFF7C0D4 (sub_FFF7C0B4) [Code_Near_Call]
;   <- 0xFFF7C16F (sub_FFF7C0B4) [Code_Near_Call]
;   <- 0xFFF7C961 (sub_FFF7C919) [Code_Near_Call]
;   <- 0xFFF7C97B (sub_FFF7C919) [Code_Near_Call]
;   <- 0xFFF7CA71 (sub_FFF7C919) [Code_Near_Call]
; ============================================================================

sub_FFF7BAA9:
  ; XREF IN: 0xFFF5413D(Code_Near_Call), 0xFFF5414D(Code_Near_Call), 0xFFF5440A(Code_Near_Call), 0xFFF7AFD4(Code_Near_Call), 0xFFF7B4FE(Code_Near_Call), 0xFFF7C0D4(Code_Near_Call), 0xFFF7C16F(Code_Near_Call), 0xFFF7C961(Code_Near_Call), ... (+2)
  FFF7BAA9  6E67              pushm   r6-r7
  FFF7BAAB  FB720000F07F      mov.l   #7FF00000h, r7
  FFF7BAB1  EF2E              mov.l   r2, r14
  FFF7BAB3  EF4F              mov.l   r4, r15
  FFF7BAB5  FF4572            and     r7, r2, r5
  FFF7BAB8  FF4674            and     r7, r4, r6
  FFF7BABB  7722FFFF0F        and     #0FFFFFh, r2
  FFF7BAC0  7724FFFF0F        and     #0FFFFFh, r4
  FFF7BAC5  4775              cmp     r7, r5
  FFF7BAC7  201A              beq.b   loc_FFF7BAE1  ; XREF OUT: 0xFFF7BAE1:loc_FFF7BAE1
loc_FFF7BAC9:
  ; XREF IN: 0xFFF7BAE3(Code_Near_Jump)
  FFF7BAC9  4776              cmp     r7, r6
  FFF7BACB  201F              beq.b   loc_FFF7BAEA  ; XREF OUT: 0xFFF7BAEA:loc_FFF7BAEA
loc_FFF7BACD:
  ; XREF IN: 0xFFF7BAEC(Code_Near_Jump)
  FFF7BACD  6105              cmp     #0, r5
  FFF7BACF  2024              beq.b   loc_FFF7BAF3  ; XREF OUT: 0xFFF7BAF3:loc_FFF7BAF3
loc_FFF7BAD1:
  ; XREF IN: 0xFFF7BAF9(Code_Near_Jump)
  FFF7BAD1  47EF              cmp     r14, r15
  FFF7BAD3  1C                bne.s   loc_FFF7BAD7  ; XREF OUT: 0xFFF7BAD7:loc_FFF7BAD7
  FFF7BAD4  4713              cmp     r1, r3
  FFF7BAD6  16                beq.s   loc_FFF7BADC  ; XREF OUT: 0xFFF7BADC:loc_FFF7BADC
loc_FFF7BAD7:
  ; XREF IN: 0xFFF7BAD3(Code_Near_Jump), 0xFFF7BAF5(Code_Near_Jump), 0xFFF7BAFD(Code_Near_Jump)
  FFF7BAD7  6601              mov.l   #0, r1
  FFF7BAD9  3F6702            rtsd    #8, r6-r7
loc_FFF7BADC:
  ; XREF IN: 0xFFF7BAD6(Code_Near_Jump)
  FFF7BADC  6611              mov.l   #1, r1
  FFF7BADE  3F6702            rtsd    #8, r6-r7
loc_FFF7BAE1:
  ; XREF IN: 0xFFF7BAC7(Code_Near_Jump)
  FFF7BAE1  5712              or      r1, r2
  FFF7BAE3  20E6              beq.b   loc_FFF7BAC9  ; XREF OUT: 0xFFF7BAC9:loc_FFF7BAC9
  FFF7BAE5  6601              mov.l   #0, r1
  FFF7BAE7  3F6702            rtsd    #8, r6-r7
loc_FFF7BAEA:
  ; XREF IN: 0xFFF7BACB(Code_Near_Jump)
  FFF7BAEA  5734              or      r3, r4
  FFF7BAEC  20E1              beq.b   loc_FFF7BACD  ; XREF OUT: 0xFFF7BACD:loc_FFF7BACD
  FFF7BAEE  6601              mov.l   #0, r1
  FFF7BAF0  3F6702            rtsd    #8, r6-r7
loc_FFF7BAF3:
  ; XREF IN: 0xFFF7BACF(Code_Near_Jump)
  FFF7BAF3  6106              cmp     #0, r6
  FFF7BAF5  21E2              bne.b   loc_FFF7BAD7  ; XREF OUT: 0xFFF7BAD7:loc_FFF7BAD7
  FFF7BAF7  4712              cmp     r1, r2
  FFF7BAF9  21D8              bne.b   loc_FFF7BAD1  ; XREF OUT: 0xFFF7BAD1:loc_FFF7BAD1
  FFF7BAFB  5734              or      r3, r4
  FFF7BAFD  21DA              bne.b   loc_FFF7BAD7  ; XREF OUT: 0xFFF7BAD7:loc_FFF7BAD7
  FFF7BAFF  6611              mov.l   #1, r1
  FFF7BB01  3F6702            rtsd    #8, r6-r7
