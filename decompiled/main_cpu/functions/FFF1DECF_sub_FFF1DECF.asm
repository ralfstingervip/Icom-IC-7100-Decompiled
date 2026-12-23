; ============================================================================
; Function: sub_FFF1DECF
; Address:  0xFFF1DECF - 0xFFF1DF5B (size=140 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28CE7 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28EEA (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF2905F (sub_FFF28FBC) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF1D8CA (sub_FFF1D8CA) [Code_Near_Call]
;   -> 0xFFF1DC9A (sub_FFF1DC9A) [Code_Near_Call]
;   -> 0xFFF1DD75 (sub_FFF1DD75) [Code_Near_Call]
;   -> 0xFFF05D26 (sub_FFF05D26) [Code_Near_Call]
;   -> 0xFFF1DFA9 (sub_FFF1DFA9) [Code_Near_Call]
;   -> 0xFFF1E050 (sub_FFF1E050) [Code_Near_Call]
;   -> 0xFFF1E125 (sub_FFF1E125) [Code_Near_Call]
;   -> 0xFFF05D70 (sub_FFF05D70) [Code_Near_Call]
;   -> 0xFFF1EBB1 (sub_FFF1EBB1) [Code_Near_Call]
;   -> 0xFFF1DE03 (sub_FFF1DE03) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF1DECF:
  ; XREF IN: 0xFFF28CE7(Code_Near_Call), 0xFFF28EEA(Code_Near_Call), 0xFFF2905F(Code_Near_Call)
  FFF1DECF  6E67              pushm   r6-r7
  FFF1DED1  39F9F9            bsr.w   sub_FFF1D8CA  ; XREF OUT: 0xFFF1D8CA:sub_FFF1D8CA
  FFF1DED4  EF17              mov.l   r1, r7
  FFF1DED6  39C4FD            bsr.w   sub_FFF1DC9A  ; XREF OUT: 0xFFF1DC9A:sub_FFF1DC9A
  FFF1DED9  399CFE            bsr.w   sub_FFF1DD75  ; XREF OUT: 0xFFF1DD75:sub_FFF1DD75
  FFF1DEDC  EF16              mov.l   r1, r6
  FFF1DEDE  05487EFE          bsr.a   sub_FFF05D26  ; XREF OUT: 0xFFF05D26:sub_FFF05D26
  FFF1DEE2  6101              cmp     #0, r1
  FFF1DEE4  2140              bne.b   loc_FFF1DF24  ; XREF OUT: 0xFFF1DF24:loc_FFF1DF24
  FFF1DEE6  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1DEEC  F457              btst    #7, [r5].b
  FFF1DEEE  2136              bne.b   loc_FFF1DF24  ; XREF OUT: 0xFFF1DF24:loc_FFF1DF24
  FFF1DEF0  6107              cmp     #0, r7
  FFF1DEF2  2120              bne.b   loc_FFF1DF12  ; XREF OUT: 0xFFF1DF12:loc_FFF1DF12
  FFF1DEF4  6106              cmp     #0, r6
  FFF1DEF6  2112              bne.b   loc_FFF1DF08  ; XREF OUT: 0xFFF1DF08:loc_FFF1DF08
  FFF1DEF8  39B100            bsr.w   sub_FFF1DFA9  ; XREF OUT: 0xFFF1DFA9:sub_FFF1DFA9
  FFF1DEFB  6101              cmp     #0, r1
  FFF1DEFD  2120              bne.b   loc_FFF1DF1D  ; XREF OUT: 0xFFF1DF1D:loc_FFF1DF1D
  FFF1DEFF  395101            bsr.w   sub_FFF1E050  ; XREF OUT: 0xFFF1E050:sub_FFF1E050
  FFF1DF02  6101              cmp     #0, r1
  FFF1DF04  2119              bne.b   loc_FFF1DF1D  ; XREF OUT: 0xFFF1DF1D:loc_FFF1DF1D
  FFF1DF06  2E1E              bra.b   loc_FFF1DF24  ; XREF OUT: 0xFFF1DF24:loc_FFF1DF24
loc_FFF1DF08:
  ; XREF IN: 0xFFF1DEF6(Code_Near_Jump)
  FFF1DF08  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1DF0E  C346              mov.b   r6, [r4]
  FFF1DF10  2E0D              bra.b   loc_FFF1DF1D  ; XREF OUT: 0xFFF1DF1D:loc_FFF1DF1D
loc_FFF1DF12:
  ; XREF IN: 0xFFF1DEF2(Code_Near_Jump)
  FFF1DF12  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1DF18  5845              movu.b  [r4], r5
  FFF1DF1A  6105              cmp     #0, r5
  FFF1DF1C  10                beq.s   loc_FFF1DF24  ; XREF OUT: 0xFFF1DF24:loc_FFF1DF24
loc_FFF1DF1D:
  ; XREF IN: 0xFFF1DEFD(Code_Near_Jump), 0xFFF1DF04(Code_Near_Jump), 0xFFF1DF10(Code_Near_Jump)
  FFF1DF1D  390802            bsr.w   sub_FFF1E125  ; XREF OUT: 0xFFF1E125:sub_FFF1E125
  FFF1DF20  05507EFE          bsr.a   sub_FFF05D70  ; XREF OUT: 0xFFF05D70:sub_FFF05D70
loc_FFF1DF24:
  ; XREF IN: 0xFFF1DEE4(Code_Near_Jump), 0xFFF1DEEE(Code_Near_Jump), 0xFFF1DF06(Code_Near_Jump), 0xFFF1DF1C(Code_Near_Jump)
  FFF1DF24  398D0C            bsr.w   sub_FFF1EBB1  ; XREF OUT: 0xFFF1EBB1:sub_FFF1EBB1
  FFF1DF27  39DCFE            bsr.w   sub_FFF1DE03  ; XREF OUT: 0xFFF1DE03:sub_FFF1DE03
  FFF1DF2A  FB220EAB0000      mov.l   #byte_AB0E, r2  ; XREF OUT: 0x0000AB0E:byte_AB0E
  FFF1DF30  FB120BAB0000      mov.l   #byte_AB0B, r1  ; XREF OUT: 0x0000AB0B:byte_AB0B
  FFF1DF36  6633              mov.l   #3, r3
  FFF1DF38  05C3D605          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1DF3C  6101              cmp     #0, r1
  FFF1DF3E  201A              beq.b   loc_FFF1DF58  ; XREF OUT: 0xFFF1DF58:loc_FFF1DF58
  FFF1DF40  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1DF46  F054              bset    #4, [r5].b
  FFF1DF48  FB220BAB0000      mov.l   #byte_AB0B, r2  ; XREF OUT: 0x0000AB0B:byte_AB0B
  FFF1DF4E  FB120EAB0000      mov.l   #byte_AB0E, r1  ; XREF OUT: 0x0000AB0E:byte_AB0E
  FFF1DF54  6633              mov.l   #3, r3
  FFF1DF56  7F8F              smovf
loc_FFF1DF58:
  ; XREF IN: 0xFFF1DF3E(Code_Near_Jump)
  FFF1DF58  3F6702            rtsd    #8, r6-r7
