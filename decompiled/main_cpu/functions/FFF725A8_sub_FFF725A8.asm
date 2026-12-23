; ============================================================================
; Function: sub_FFF725A8
; Address:  0xFFF725A8 - 0xFFF72615 (size=109 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF737DD (sub_FFF736DD) [Code_Near_Call]
;   <- 0xFFF73AC9 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF756FE (sub_FFF7563D) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF7788A (sub_FFF7788A) [Code_Near_Call]
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF7742C (sub_FFF7742C) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF745AD (sub_FFF745AD) [Code_Near_Call]
;   -> 0xFFF77464 (sub_FFF77464) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF725A8:
  ; XREF IN: 0xFFF737DD(Code_Near_Call), 0xFFF73AC9(Code_Near_Call), 0xFFF756FE(Code_Near_Call)
  FFF725A8  6E68              pushm   r6-r8
  FFF725AA  FB42D82B0000      mov.l   #byte_2BD8, r4  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF725B0  AB96              mov.l   38h[r1], r6
  FFF725B2  EC45              mov.l   [r4], r5
  FFF725B4  A86A              mov.l   4[r6], r2
  FFF725B6  3E6B00            mov.l   #0, 2Ch[r6]
  FFF725B9  E556020A          mov.l   8[r5], 28h[r6]
  FFF725BD  A0D6              mov.l   r6, 8[r5]
  FFF725BF  AAE5              mov.l   28h[r6], r5
  FFF725C1  EF17              mov.l   r1, r7
  FFF725C3  6105              cmp     #0, r5
  FFF725C5  13                beq.s   loc_FFF725C8  ; XREF OUT: 0xFFF725C8:loc_FFF725C8
  FFF725C6  A2DE              mov.l   r6, 2Ch[r5]
loc_FFF725C8:
  ; XREF IN: 0xFFF725C5(Code_Near_Jump)
  FFF725C8  EF71              mov.l   r7, r1
  FFF725CA  05C05200          bsr.a   sub_FFF7788A  ; XREF OUT: 0xFFF7788A:sub_FFF7788A
  FFF725CE  71711C            add     #1Ch, r7, r1
  FFF725D1  05E07F00          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF725D5  E5770708          mov.l   1Ch[r7], 20h[r7]
  FFF725D9  B87D              movu.w  2[r7], r5
  FFF725DB  EF71              mov.l   r7, r1
  FFF725DD  65E5              or      #0Eh, r5
  FFF725DF  907D              mov.w   r5, 2[r7]
  FFF725E1  053A4E00          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF725E5  A8E2              mov.l   8[r6], r2
  FFF725E7  AB79              mov.l   34h[r7], r1
  FFF725E9  05434E00          bsr.a   sub_FFF7742C  ; XREF OUT: 0xFFF7742C:sub_FFF7742C
  FFF725ED  EF16              mov.l   r1, r6
  FFF725EF  EF71              mov.l   r7, r1
  FFF725F1  05F64D00          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF725F5  6602              mov.l   #0, r2
  FFF725F7  EF71              mov.l   r7, r1
  FFF725F9  39B41F            bsr.w   sub_FFF745AD  ; XREF OUT: 0xFFF745AD:sub_FFF745AD
  FFF725FC  EF18              mov.l   r1, r8
  FFF725FE  6106              cmp     #0, r6
  FFF72600  18                bne.s   loc_FFF72608  ; XREF OUT: 0xFFF72608:loc_FFF72608
  FFF72601  AB79              mov.l   34h[r7], r1
  FFF72603  05614E00          bsr.a   sub_FFF77464  ; XREF OUT: 0xFFF77464:sub_FFF77464
  FFF72607  09                bra.s   loc_FFF72610  ; XREF OUT: 0xFFF72610:loc_FFF72610
loc_FFF72608:
  ; XREF IN: 0xFFF72600(Code_Near_Jump)
  FFF72608  6622              mov.l   #2, r2
  FFF7260A  EF61              mov.l   r6, r1
  FFF7260C  051C5000          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF72610:
  ; XREF IN: 0xFFF72607(Code_Near_Jump)
  FFF72610  EF81              mov.l   r8, r1
  FFF72612  3F6803            rtsd    #0Ch, r6-r8
