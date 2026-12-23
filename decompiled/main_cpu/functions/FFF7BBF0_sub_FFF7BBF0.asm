; ============================================================================
; Function: sub_FFF7BBF0
; Address:  0xFFF7BBF0 - 0xFFF7BC64 (size=116 bytes, chunks=1)
; Callers (33):
;   <- 0xFFF1B00F (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B037 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B151 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B165 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B181 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B195 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF1B238 (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF5420D (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54235 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54345 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54359 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54375 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54389 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5441A (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54476 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF54490 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5B377 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5CA88 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF7B003 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B025 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B08B (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B0E1 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B1A5 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B1CE (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B238 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B292 (sub_FFF7AFB4) [Code_Near_Call]
;   <- 0xFFF7B3C1 (sub_FFF7B389) [Code_Near_Call]
;   <- 0xFFF7B521 (sub_FFF7B4D3) [Code_Near_Call]
;   <- 0xFFF7C0E9 (sub_FFF7C0B4) [Code_Near_Call]
;   <- 0xFFF7C10C (sub_FFF7C0B4) [Code_Near_Call]
;   <- 0xFFF7C17F (sub_FFF7C0B4) [Code_Near_Call]
;   <- 0xFFF7C98C (sub_FFF7C919) [Code_Near_Call]
;   <- 0xFFF7C9AF (sub_FFF7C919) [Code_Near_Call]
; ============================================================================

sub_FFF7BBF0:
  ; XREF IN: 0xFFF1B00F(Code_Near_Call), 0xFFF1B037(Code_Near_Call), 0xFFF1B151(Code_Near_Call), 0xFFF1B165(Code_Near_Call), 0xFFF1B181(Code_Near_Call), 0xFFF1B195(Code_Near_Call), 0xFFF1B238(Code_Near_Call), 0xFFF5420D(Code_Near_Call), ... (+25)
  FFF7BBF0  6E67              pushm   r6-r7
  FFF7BBF2  FB720000F07F      mov.l   #7FF00000h, r7
  FFF7BBF8  EF2E              mov.l   r2, r14
  FFF7BBFA  EF4F              mov.l   r4, r15
  FFF7BBFC  FF4572            and     r7, r2, r5
  FFF7BBFF  FF4674            and     r7, r4, r6
  FFF7BC02  7722FFFF0F        and     #0FFFFFh, r2
  FFF7BC07  7724FFFF0F        and     #0FFFFFh, r4
  FFF7BC0C  4775              cmp     r7, r5
  FFF7BC0E  2033              beq.b   loc_FFF7BC41  ; XREF OUT: 0xFFF7BC41:loc_FFF7BC41
loc_FFF7BC10:
  ; XREF IN: 0xFFF7BC43(Code_Near_Jump)
  FFF7BC10  4776              cmp     r7, r6
  FFF7BC12  2038              beq.b   loc_FFF7BC4A  ; XREF OUT: 0xFFF7BC4A:loc_FFF7BC4A
loc_FFF7BC14:
  ; XREF IN: 0xFFF7BC4C(Code_Near_Jump)
  FFF7BC14  6105              cmp     #0, r5
  FFF7BC16  203D              beq.b   loc_FFF7BC53  ; XREF OUT: 0xFFF7BC53:loc_FFF7BC53
loc_FFF7BC18:
  ; XREF IN: 0xFFF7BC55(Code_Near_Jump), 0xFFF7BC59(Code_Near_Jump), 0xFFF7BC5D(Code_Near_Jump)
  FFF7BC18  EFF7              mov.l   r15, r7
  FFF7BC1A  FC37E7            xor     r14, r7
  FFF7BC1D  271C              bn.b    loc_FFF7BC39  ; XREF OUT: 0xFFF7BC39:loc_FFF7BC39
  FFF7BC1F  7DFE              btst    #1Fh, r14
  FFF7BC21  210D              bne.b   loc_FFF7BC2E  ; XREF OUT: 0xFFF7BC2E:loc_FFF7BC2E
  FFF7BC23  4331              sub     r3, r1
  FFF7BC25  FC03FE            sbb     r15, r14
  FFF7BC28  FCDB13            scltu.l r1
  FFF7BC2B  3F6702            rtsd    #8, r6-r7
loc_FFF7BC2E:
  ; XREF IN: 0xFFF7BC21(Code_Near_Jump)
  FFF7BC2E  4313              sub     r1, r3
  FFF7BC30  FC03EF            sbb     r14, r15
  FFF7BC33  FCDB13            scltu.l r1
  FFF7BC36  3F6702            rtsd    #8, r6-r7
loc_FFF7BC39:
  ; XREF IN: 0xFFF7BC1D(Code_Near_Jump)
  FFF7BC39  610F              cmp     #0, r15
  FFF7BC3B  FCDB16            scpz.l  r1
  FFF7BC3E  3F6702            rtsd    #8, r6-r7
loc_FFF7BC41:
  ; XREF IN: 0xFFF7BC0E(Code_Near_Jump)
  FFF7BC41  5712              or      r1, r2
  FFF7BC43  20CD              beq.b   loc_FFF7BC10  ; XREF OUT: 0xFFF7BC10:loc_FFF7BC10
  FFF7BC45  6611              mov.l   #1, r1
  FFF7BC47  3F6702            rtsd    #8, r6-r7
loc_FFF7BC4A:
  ; XREF IN: 0xFFF7BC12(Code_Near_Jump)
  FFF7BC4A  5734              or      r3, r4
  FFF7BC4C  20C8              beq.b   loc_FFF7BC14  ; XREF OUT: 0xFFF7BC14:loc_FFF7BC14
  FFF7BC4E  6611              mov.l   #1, r1
  FFF7BC50  3F6702            rtsd    #8, r6-r7
loc_FFF7BC53:
  ; XREF IN: 0xFFF7BC16(Code_Near_Jump)
  FFF7BC53  6106              cmp     #0, r6
  FFF7BC55  21C3              bne.b   loc_FFF7BC18  ; XREF OUT: 0xFFF7BC18:loc_FFF7BC18
  FFF7BC57  5712              or      r1, r2
  FFF7BC59  21BF              bne.b   loc_FFF7BC18  ; XREF OUT: 0xFFF7BC18:loc_FFF7BC18
  FFF7BC5B  5734              or      r3, r4
  FFF7BC5D  21BB              bne.b   loc_FFF7BC18  ; XREF OUT: 0xFFF7BC18:loc_FFF7BC18
  FFF7BC5F  6601              mov.l   #0, r1
  FFF7BC61  3F6702            rtsd    #8, r6-r7
