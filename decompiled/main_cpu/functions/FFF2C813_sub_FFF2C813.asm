; ============================================================================
; Function: sub_FFF2C813
; Address:  0xFFF2C813 - 0xFFF2C84E (size=59 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FC38 (sub_FFF1FC30) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2C84E (sub_FFF2C84E) [Code_Near_Call]
;   -> 0xFFF2C904 (sub_FFF2C904) [Code_Near_Call]
; ============================================================================

sub_FFF2C813:
  ; XREF IN: 0xFFF1FC38(Code_Near_Call)
  FFF2C813  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C819  5C34              movu.w  [r3], r4
  FFF2C81B  5B11              movu.b  r1, r1
  FFF2C81D  7545FF            mov.l   #-1, r5
  FFF2C820  755426            cmp     #26h, r4 ; '&'
  FFF2C823  10                beq.s   loc_FFF2C82B  ; XREF OUT: 0xFFF2C82B:loc_FFF2C82B
  FFF2C824  75549E            cmp     #-62h, r4
  FFF2C827  2014              beq.b   loc_FFF2C83B  ; XREF OUT: 0xFFF2C83B:loc_FFF2C83B
  FFF2C829  2E22              bra.b   loc_FFF2C84B  ; XREF OUT: 0xFFF2C84B:loc_FFF2C84B
loc_FFF2C82B:
  ; XREF IN: 0xFFF2C823(Code_Near_Jump)
  FFF2C82B  FB42E05AF8FF      mov.l   #unk_FFF85AE0, r4  ; XREF OUT: 0xFFF85AE0:unk_FFF85AE0
  FFF2C831  6C31              shll    #3, r1
  FFF2C833  FEC141            movu.b  [r1, r4], r1
  FFF2C836  391800            bsr.w   sub_FFF2C84E  ; XREF OUT: 0xFFF2C84E:sub_FFF2C84E
  FFF2C839  2E10              bra.b   loc_FFF2C849  ; XREF OUT: 0xFFF2C849:loc_FFF2C849
loc_FFF2C83B:
  ; XREF IN: 0xFFF2C827(Code_Near_Jump)
  FFF2C83B  FB42185BF8FF      mov.l   #unk_FFF85B18, r4  ; XREF OUT: 0xFFF85B18:unk_FFF85B18
  FFF2C841  6C31              shll    #3, r1
  FFF2C843  FEC141            movu.b  [r1, r4], r1
  FFF2C846  39BE00            bsr.w   sub_FFF2C904  ; XREF OUT: 0xFFF2C904:sub_FFF2C904
loc_FFF2C849:
  ; XREF IN: 0xFFF2C839(Code_Near_Jump)
  FFF2C849  EF15              mov.l   r1, r5
loc_FFF2C84B:
  ; XREF IN: 0xFFF2C829(Code_Near_Jump)
  FFF2C84B  EF51              mov.l   r5, r1
  FFF2C84D  02                rts
