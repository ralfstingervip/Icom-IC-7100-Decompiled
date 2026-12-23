; ============================================================================
; Function: sub_FFF4FF8F
; Address:  0xFFF4FF8F - 0xFFF50063 (size=212 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF501A1 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF501CF (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50223 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50246 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF5028D (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50346 (sub_FFF50320) [Code_Near_Call]
;   <- 0xFFF5034D (sub_FFF50320) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF52CFE (sub_FFF52CFE) [Code_Near_Call]
;   -> 0xFFF52C3D (sub_FFF52C3D) [Code_Near_Call]
; ============================================================================

sub_FFF4FF8F:
  ; XREF IN: 0xFFF501A1(Code_Near_Call), 0xFFF501CF(Code_Near_Call), 0xFFF50223(Code_Near_Call), 0xFFF50246(Code_Near_Call), 0xFFF5028D(Code_Near_Call), 0xFFF50346(Code_Near_Call), 0xFFF5034D(Code_Near_Call)
  FFF4FF8F  6E69              pushm   r6-r9
  FFF4FF91  5B11              movu.b  r1, r1
  FFF4FF93  FB4221C30000      mov.l   #byte_C321, r4  ; XREF OUT: 0x0000C321:byte_C321
  FFF4FF99  6111              cmp     #1, r1
  FFF4FF9B  1F                bne.s   loc_FFF4FFA2  ; XREF OUT: 0xFFF4FFA2:loc_FFF4FFA2
  FFF4FF9C  FB4220C30000      mov.l   #byte_C320, r4  ; XREF OUT: 0x0000C320:byte_C320
loc_FFF4FFA2:
  ; XREF IN: 0xFFF4FF9B(Code_Near_Jump)
  FFF4FFA2  5845              movu.b  [r4], r5
  FFF4FFA4  6125              cmp     #2, r5
  FFF4FFA6  200C              beq.b   loc_FFF4FFB2  ; XREF OUT: 0xFFF4FFB2:loc_FFF4FFB2
  FFF4FFA8  6115              cmp     #1, r5
  FFF4FFAA  200C              beq.b   loc_FFF4FFB6  ; XREF OUT: 0xFFF4FFB6:loc_FFF4FFB6
  FFF4FFAC  6135              cmp     #3, r5
  FFF4FFAE  201D              beq.b   loc_FFF4FFCB  ; XREF OUT: 0xFFF4FFCB:loc_FFF4FFCB
  FFF4FFB0  2E37              bra.b   loc_FFF4FFE7  ; XREF OUT: 0xFFF4FFE7:loc_FFF4FFE7
loc_FFF4FFB2:
  ; XREF IN: 0xFFF4FFA6(Code_Near_Jump)
  FFF4FFB2  6618              mov.l   #1, r8
  FFF4FFB4  2E3C              bra.b   loc_FFF4FFF0  ; XREF OUT: 0xFFF4FFF0:loc_FFF4FFF0
loc_FFF4FFB6:
  ; XREF IN: 0xFFF4FFAA(Code_Near_Jump)
  FFF4FFB6  FB9220C30000      mov.l   #byte_C320, r9  ; XREF OUT: 0x0000C320:byte_C320
  FFF4FFBC  599304            movu.b  4[r9], r3
  FFF4FFBF  6608              mov.l   #0, r8
  FFF4FFC1  6627              mov.l   #2, r7
  FFF4FFC3  FB6224C30000      mov.l   #byte_C324, r6  ; XREF OUT: 0x0000C324:byte_C324
  FFF4FFC9  2E3F              bra.b   loc_FFF50008  ; XREF OUT: 0xFFF50008:loc_FFF50008
loc_FFF4FFCB:
  ; XREF IN: 0xFFF4FFAE(Code_Near_Jump)
  FFF4FFCB  FB9220C30000      mov.l   #byte_C320, r9  ; XREF OUT: 0x0000C320:byte_C320
  FFF4FFD1  59952B            movu.b  2Bh[r9], r5
  FFF4FFD4  6628              mov.l   #2, r8
  FFF4FFD6  6607              mov.l   #0, r7
  FFF4FFD8  6633              mov.l   #3, r3
  FFF4FFDA  6105              cmp     #0, r5
  FFF4FFDC  1B                bne.s   loc_FFF4FFDF  ; XREF OUT: 0xFFF4FFDF:loc_FFF4FFDF
  FFF4FFDD  6623              mov.l   #2, r3
loc_FFF4FFDF:
  ; XREF IN: 0xFFF4FFDC(Code_Near_Jump)
  FFF4FFDF  FB624BC30000      mov.l   #byte_C34B, r6  ; XREF OUT: 0x0000C34B:byte_C34B
  FFF4FFE5  2E23              bra.b   loc_FFF50008  ; XREF OUT: 0xFFF50008:loc_FFF50008
loc_FFF4FFE7:
  ; XREF IN: 0xFFF4FFB0(Code_Near_Jump)
  FFF4FFE7  6608              mov.l   #0, r8
  FFF4FFE9  5B22              movu.b  r2, r2
  FFF4FFEB  EF87              mov.l   r8, r7
  FFF4FFED  6102              cmp     #0, r2
  FFF4FFEF  13                beq.s   loc_FFF4FFF2  ; XREF OUT: 0xFFF4FFF2:loc_FFF4FFF2
loc_FFF4FFF0:
  ; XREF IN: 0xFFF4FFB4(Code_Near_Jump)
  FFF4FFF0  6617              mov.l   #1, r7
loc_FFF4FFF2:
  ; XREF IN: 0xFFF4FFEF(Code_Near_Jump)
  FFF4FFF2  FB9220C30000      mov.l   #byte_C320, r9  ; XREF OUT: 0x0000C320:byte_C320
  FFF4FFF8  599503            movu.b  3[r9], r5
  FFF4FFFB  6633              mov.l   #3, r3
  FFF4FFFD  6105              cmp     #0, r5
  FFF4FFFF  1B                bne.s   loc_FFF50002  ; XREF OUT: 0xFFF50002:loc_FFF50002
  FFF50000  6623              mov.l   #2, r3
loc_FFF50002:
  ; XREF IN: 0xFFF4FFFF(Code_Near_Jump)
  FFF50002  FB6223C30000      mov.l   #byte_C323, r6  ; XREF OUT: 0x0000C323:byte_C323
loc_FFF50008:
  ; XREF IN: 0xFFF4FFC9(Code_Near_Jump), 0xFFF4FFE5(Code_Near_Jump)
  FFF50008  6111              cmp     #1, r1
  FFF5000A  202E              beq.b   loc_FFF50038  ; XREF OUT: 0xFFF50038:loc_FFF50038
  FFF5000C  EF81              mov.l   r8, r1
  FFF5000E  EF72              mov.l   r7, r2
  FFF50010  05EE2C00          bsr.a   sub_FFF52CFE  ; XREF OUT: 0xFFF52CFE:sub_FFF52CFE
  FFF50014  FB4213E90000      mov.l   #byte_E913, r4  ; XREF OUT: 0x0000E913:byte_E913
  FFF5001A  C064              mov.b   [r6], [r4]
  FFF5001C  FB4214E90000      mov.l   #byte_E914, r4  ; XREF OUT: 0x0000E914:byte_E914
  FFF50022  C19401            mov.b   1[r9], [r4]
  FFF50025  FB4215E90000      mov.l   #byte_E915, r4  ; XREF OUT: 0x0000E915:byte_E915
  FFF5002B  C348              mov.b   r8, [r4]
  FFF5002D  FB4216E90000      mov.l   #byte_E916, r4  ; XREF OUT: 0x0000E916:byte_E916
  FFF50033  C347              mov.b   r7, [r4]
  FFF50035  3F6904            rtsd    #10h, r6-r9
loc_FFF50038:
  ; XREF IN: 0xFFF5000A(Code_Near_Jump)
  FFF50038  EF81              mov.l   r8, r1
  FFF5003A  EF72              mov.l   r7, r2
  FFF5003C  05012C00          bsr.a   sub_FFF52C3D  ; XREF OUT: 0xFFF52C3D:sub_FFF52C3D
  FFF50040  FB420FE90000      mov.l   #byte_E90F, r4  ; XREF OUT: 0x0000E90F:byte_E90F
  FFF50046  FB5211E90000      mov.l   #byte_E911, r5  ; XREF OUT: 0x0000E911:byte_E911
  FFF5004C  C064              mov.b   [r6], [r4]
  FFF5004E  FB4210E90000      mov.l   #byte_E910, r4  ; XREF OUT: 0x0000E910:byte_E910
  FFF50054  C358              mov.b   r8, [r5]
  FFF50056  FB5212E90000      mov.l   #byte_E912, r5  ; XREF OUT: 0x0000E912:byte_E912
  FFF5005C  C094              mov.b   [r9], [r4]
  FFF5005E  C357              mov.b   r7, [r5]
  FFF50060  3F6904            rtsd    #10h, r6-r9
