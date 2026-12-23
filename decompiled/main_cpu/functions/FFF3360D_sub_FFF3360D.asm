; ============================================================================
; Function: sub_FFF3360D
; Address:  0xFFF3360D - 0xFFF33682 (size=117 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF33696 (sub_FFF33682) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF61DA0 (sub_FFF61DA0) [Code_Near_Call]
;   -> 0xFFF61DD3 (sub_FFF61DD3) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EB9D: 'DV    '
; ============================================================================

sub_FFF3360D:
  ; XREF IN: 0xFFF33696(Code_Near_Call)
  FFF3360D  6E67              pushm   r6-r7
  FFF3360F  FB229DEBF9FF      mov.l   #aDv_1, r2; "DV    "  ; XREF OUT: 0xFFF9EB9D:aDv_1
  FFF33615  FB12B3210000      mov.l   #byte_21B3, r1  ; XREF OUT: 0x000021B3:byte_21B3
  FFF3361B  6663              mov.l   #6, r3
  FFF3361D  05DE7F04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF33621  6616              mov.l   #1, r6
  FFF33623  6101              cmp     #0, r1
  FFF33625  1B                bne.s   loc_FFF33628  ; XREF OUT: 0xFFF33628:loc_FFF33628
  FFF33626  6606              mov.l   #0, r6
loc_FFF33628:
  ; XREF IN: 0xFFF33625(Code_Near_Jump)
  FFF33628  FB22AEEAF9FF      mov.l   #aRx_2, r2; "RX"  ; XREF OUT: 0xFFF9EAAE:aRx_2
  FFF3362E  FB12BA210000      mov.l   #byte_21BA, r1  ; XREF OUT: 0x000021BA:byte_21BA
  FFF33634  6623              mov.l   #2, r3
  FFF33636  05C57F04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF3363A  6101              cmp     #0, r1
  FFF3363C  FCDB41            scne.l  r4
  FFF3363F  6C16              shll    #1, r6
  FFF33641  FB326EC9F9FF      mov.l   #unk_FFF9C96E, r3  ; XREF OUT: 0xFFF9C96E:unk_FFF9C96E
  FFF33647  4B46              add     r4, r6
  FFF33649  FEC631            movu.b  [r6, r3], r1
  FFF3364C  6131              cmp     #3, r1
  FFF3364E  2131              bne.b   loc_FFF3367F  ; XREF OUT: 0xFFF3367F:loc_FFF3367F
  FFF33650  FB12A8210000      mov.l   #byte_21A8, r1  ; XREF OUT: 0x000021A8:byte_21A8
  FFF33656  6607              mov.l   #0, r7
  FFF33658  0548E702          bsr.a   sub_FFF61DA0  ; XREF OUT: 0xFFF61DA0:sub_FFF61DA0
  FFF3365C  EF76              mov.l   r7, r6
  FFF3365E  6101              cmp     #0, r1
  FFF33660  13                beq.s   loc_FFF33663  ; XREF OUT: 0xFFF33663:loc_FFF33663
  FFF33661  6617              mov.l   #1, r7
loc_FFF33663:
  ; XREF IN: 0xFFF33660(Code_Near_Jump)
  FFF33663  FB12A8210000      mov.l   #byte_21A8, r1  ; XREF OUT: 0x000021A8:byte_21A8
  FFF33669  056AE702          bsr.a   sub_FFF61DD3  ; XREF OUT: 0xFFF61DD3:sub_FFF61DD3
  FFF3366D  6101              cmp     #0, r1
  FFF3366F  13                beq.s   loc_FFF33672  ; XREF OUT: 0xFFF33672:loc_FFF33672
  FFF33670  6616              mov.l   #1, r6
loc_FFF33672:
  ; XREF IN: 0xFFF3366F(Code_Near_Jump)
  FFF33672  6C17              shll    #1, r7
  FFF33674  FB4272C9F9FF      mov.l   #unk_FFF9C972, r4  ; XREF OUT: 0xFFF9C972:unk_FFF9C972
  FFF3367A  4B67              add     r6, r7
  FFF3367C  FEC741            movu.b  [r7, r4], r1
loc_FFF3367F:
  ; XREF IN: 0xFFF3364E(Code_Near_Jump)
  FFF3367F  3F6702            rtsd    #8, r6-r7
