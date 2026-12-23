; ============================================================================
; Function: sub_FFF71B2E
; Address:  0xFFF71B2E - 0xFFF71B6A (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF71C8A (sub_FFF71B73) [Code_Near_Call]
; ============================================================================

sub_FFF71B2E:
  ; XREF IN: 0xFFF71C8A(Code_Near_Call)
  FFF71B2E  7EA6              push.l  r6
  FFF71B30  ED0E02            mov.l   arg_0[sp], r14
  FFF71B33  EF4F              mov.l   r4, r15
  FFF71B35  E3E1              mov.l   r1, [r14]
  FFF71B37  EF26              mov.l   r2, r6
  FFF71B39  2E14              bra.b   loc_FFF71B4D  ; XREF OUT: 0xFFF71B4D:loc_FFF71B4D
loc_FFF71B3B:
  ; XREF IN: 0xFFF71B51(Code_Near_Jump)
  FFF71B3B  5C34              movu.w  [r3], r4
  FFF71B3D  4714              cmp     r1, r4
  FFF71B3F  2414              bgtu.b  loc_FFF71B53  ; XREF OUT: 0xFFF71B53:loc_FFF71B53
  FFF71B41  4B24              add     r2, r4
  FFF71B43  4741              cmp     r4, r1
  FFF71B45  231F              bltu.b  loc_FFF71B64  ; XREF OUT: 0xFFF71B64:loc_FFF71B64
  FFF71B47  06C13F02          sub     4[r3].uw, r15
  FFF71B4B  6263              add     #6, r3
loc_FFF71B4D:
  ; XREF IN: 0xFFF71B39(Code_Near_Jump)
  FFF71B4D  B83A              movu.w  2[r3], r2
  FFF71B4F  6102              cmp     #0, r2
  FFF71B51  21EA              bne.b   loc_FFF71B3B  ; XREF OUT: 0xFFF71B3B:loc_FFF71B3B
loc_FFF71B53:
  ; XREF IN: 0xFFF71B3F(Code_Near_Jump)
  FFF71B53  FEDF65            movu.w  [r15, r6], r5
  FFF71B56  6105              cmp     #0, r5
  FFF71B58  200C              beq.b   loc_FFF71B64  ; XREF OUT: 0xFFF71B64:loc_FFF71B64
  FFF71B5A  ED0E02            mov.l   arg_0[sp], r14
  FFF71B5D  6621              mov.l   #2, r1
  FFF71B5F  E3E5              mov.l   r5, [r14]
  FFF71B61  3F6601            rtsd    #4, r6-r6
loc_FFF71B64:
  ; XREF IN: 0xFFF71B45(Code_Near_Jump), 0xFFF71B58(Code_Near_Jump)
  FFF71B64  FB16FF            mov.l   #-1, r1
  FFF71B67  3F6601            rtsd    #4, r6-r6
