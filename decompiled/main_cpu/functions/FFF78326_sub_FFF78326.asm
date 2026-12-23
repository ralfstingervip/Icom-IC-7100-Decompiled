; ============================================================================
; Function: sub_FFF78326
; Address:  0xFFF78326 - 0xFFF78395 (size=111 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF784E3 (sub_FFF78395) [Code_Near_Call]
;   <- 0xFFF78BD1 (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78DC7 (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78FC6 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF79028 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF7911E (sub_FFF790A0) [Code_Near_Call]
;   <- 0xFFF7921C (sub_FFF79182) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7804D (sub_FFF7804D) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF78326:
  ; XREF IN: 0xFFF784E3(Code_Near_Call), 0xFFF78BD1(Code_Near_Call), 0xFFF78DC7(Code_Near_Call), 0xFFF78FC6(Code_Near_Call), 0xFFF79028(Code_Near_Call), 0xFFF7911E(Code_Near_Call), 0xFFF7921C(Code_Near_Call)
  FFF78326  6E6C              pushm   r6-r12
  FFF78328  EF4B              mov.l   r4, r11
  FFF7832A  EF39              mov.l   r3, r9
  FFF7832C  EF26              mov.l   r2, r6
  FFF7832E  EF1A              mov.l   r1, r10
  FFF78330  6608              mov.l   #0, r8
  FFF78332  EC17              mov.l   [r1], r7
  FFF78334  ED0C09            mov.l   arg_4[sp], r12
  FFF78337  2E4C              bra.b   loc_FFF78383  ; XREF OUT: 0xFFF78383:loc_FFF78383
loc_FFF78339:
  ; XREF IN: 0xFFF78385(Code_Near_Jump)
  FFF78339  A975              mov.l   10h[r7], r5
  FFF7833B  ED0E0A            mov.l   arg_8[sp], r14
  FFF7833E  ED5F03            mov.l   0Ch[r5], r15
  FFF78341  7EAE              push.l  r14
  FFF78343  7EAC              push.l  r12
  FFF78345  ED0E0A            mov.l   8+arg_0[sp], r14
  FFF78348  7EAE              push.l  r14
  FFF7834A  EF62              mov.l   r6, r2
  FFF7834C  EF93              mov.l   r9, r3
  FFF7834E  EFB4              mov.l   r11, r4
  FFF78350  EF71              mov.l   r7, r1
  FFF78352  7F1F              jsr     r15
  FFF78354  62C0              add     #0Ch, sp
  FFF78356  EF18              mov.l   r1, r8
  FFF78358  6121              cmp     #2, r1
  FFF7835A  212D              bne.b   loc_FFF78387  ; XREF OUT: 0xFFF78387:loc_FFF78387
  FFF7835C  A8F5              mov.l   8[r7], r5
  FFF7835E  6015              sub     #1, r5
  FFF78360  A0F5              mov.l   r5, 8[r7]
  FFF78362  ECC1              mov.l   [r12], r1
  FFF78364  B81D              movu.w  2[r1], r5
  FFF78366  7C45              btst    #4, r5
  FFF78368  200D              beq.b   loc_FFF78375  ; XREF OUT: 0xFFF78375:loc_FFF78375
  FFF7836A  AB7E              mov.l   34h[r7], r6
  FFF7836C  AB6F              mov.l   34h[r6], r7
  FFF7836E  A8F5              mov.l   8[r7], r5
  FFF78370  6215              add     #1, r5
  FFF78372  A0F5              mov.l   r5, 8[r7]
  FFF78374  08                bra.s   loc_FFF7837C  ; XREF OUT: 0xFFF7837C:loc_FFF7837C
loc_FFF78375:
  ; XREF IN: 0xFFF78368(Code_Near_Jump)
  FFF78375  39D8FC            bsr.w   sub_FFF7804D  ; XREF OUT: 0xFFF7804D:sub_FFF7804D
  FFF78378  EF17              mov.l   r1, r7
  FFF7837A  6606              mov.l   #0, r6
loc_FFF7837C:
  ; XREF IN: 0xFFF78374(Code_Near_Jump)
  FFF7837C  ECC1              mov.l   [r12], r1
  FFF7837E  6622              mov.l   #2, r2
  FFF78380  39A8F2            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF78383:
  ; XREF IN: 0xFFF78337(Code_Near_Jump)
  FFF78383  6107              cmp     #0, r7
  FFF78385  21B4              bne.b   loc_FFF78339  ; XREF OUT: 0xFFF78339:loc_FFF78339
loc_FFF78387:
  ; XREF IN: 0xFFF7835A(Code_Near_Jump)
  FFF78387  6107              cmp     #0, r7
  FFF78389  1D                bne.s   loc_FFF7838E  ; XREF OUT: 0xFFF7838E:loc_FFF7838E
  FFF7838A  FB8AFDB9          mov.l   #-4603h, r8
loc_FFF7838E:
  ; XREF IN: 0xFFF78389(Code_Near_Jump)
  FFF7838E  E3A7              mov.l   r7, [r10]
  FFF78390  EF81              mov.l   r8, r1
  FFF78392  3F6C07            rtsd    #1Ch, r6-r12
