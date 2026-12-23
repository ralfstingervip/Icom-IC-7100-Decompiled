; ============================================================================
; Function: sub_FFF11F21
; Address:  0xFFF11F21 - 0xFFF11FC6 (size=165 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11E1F (sub_FFF11D3E) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF11FC6 (sub_FFF11FC6) [Code_Near_Call]
;   -> 0xFFF1204E (sub_FFF1204E) [Code_Near_Call]
;   -> 0xFFF12066 (sub_FFF12066) [Code_Near_Call]
;   -> 0xFFF44751 (sub_FFF44751) [Code_Near_Call]
;   -> 0xFFF11FE7 (sub_FFF11FE7) [Code_Near_Call]
;   -> 0xFFF10EEE (sub_FFF10EEE) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF123AC (sub_FFF123AC) [Code_Near_Call]
;   -> 0xFFF122E3 (sub_FFF122E3) [Code_Near_Call]
; ============================================================================

sub_FFF11F21:
  ; XREF IN: 0xFFF11E1F(Code_Near_Call)
  FFF11F21  7EA6              push.l  r6
  FFF11F23  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11F29  F456              btst    #6, [r5].b
  FFF11F2B  10                beq.s   loc_FFF11F33  ; XREF OUT: 0xFFF11F33:loc_FFF11F33
  FFF11F2C  F05E              bclr    #6, [r5].b
  FFF11F2E  399800            bsr.w   sub_FFF11FC6  ; XREF OUT: 0xFFF11FC6:sub_FFF11FC6
  FFF11F31  2E5A              bra.b   loc_FFF11F8B  ; XREF OUT: 0xFFF11F8B:loc_FFF11F8B
loc_FFF11F33:
  ; XREF IN: 0xFFF11F2B(Code_Near_Jump)
  FFF11F33  F454              btst    #4, [r5].b
  FFF11F35  11                beq.s   loc_FFF11F3E  ; XREF OUT: 0xFFF11F3E:loc_FFF11F3E
  FFF11F36  F05C              bclr    #4, [r5].b
  FFF11F38  F05B              bclr    #3, [r5].b
  FFF11F3A  6601              mov.l   #0, r1
  FFF11F3C  2E42              bra.b   loc_FFF11F7E  ; XREF OUT: 0xFFF11F7E:loc_FFF11F7E
loc_FFF11F3E:
  ; XREF IN: 0xFFF11F35(Code_Near_Jump)
  FFF11F3E  F457              btst    #7, [r5].b
  FFF11F40  10                beq.s   loc_FFF11F48  ; XREF OUT: 0xFFF11F48:loc_FFF11F48
  FFF11F41  F05F              bclr    #7, [r5].b
  FFF11F43  390B01            bsr.w   sub_FFF1204E  ; XREF OUT: 0xFFF1204E:sub_FFF1204E
  FFF11F46  2E45              bra.b   loc_FFF11F8B  ; XREF OUT: 0xFFF11F8B:loc_FFF11F8B
loc_FFF11F48:
  ; XREF IN: 0xFFF11F40(Code_Near_Jump)
  FFF11F48  F455              btst    #5, [r5].b
  FFF11F4A  10                beq.s   loc_FFF11F52  ; XREF OUT: 0xFFF11F52:loc_FFF11F52
  FFF11F4B  F05D              bclr    #5, [r5].b
  FFF11F4D  391901            bsr.w   sub_FFF12066  ; XREF OUT: 0xFFF12066:sub_FFF12066
  FFF11F50  2E3B              bra.b   loc_FFF11F8B  ; XREF OUT: 0xFFF11F8B:loc_FFF11F8B
loc_FFF11F52:
  ; XREF IN: 0xFFF11F4A(Code_Near_Jump)
  FFF11F52  F453              btst    #3, [r5].b
  FFF11F54  202E              beq.b   loc_FFF11F82  ; XREF OUT: 0xFFF11F82:loc_FFF11F82
  FFF11F56  05FB2703          bsr.a   sub_FFF44751  ; XREF OUT: 0xFFF44751:sub_FFF44751
  FFF11F5A  6101              cmp     #0, r1
  FFF11F5C  2020              beq.b   loc_FFF11F7C  ; XREF OUT: 0xFFF11F7C:loc_FFF11F7C
  FFF11F5E  FB42E2E90000      mov.l   #byte_E9E2, r4  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF11F64  F446              btst    #6, [r4].b
  FFF11F66  2116              bne.b   loc_FFF11F7C  ; XREF OUT: 0xFFF11F7C:loc_FFF11F7C
  FFF11F68  FB42E3E90000      mov.l   #byte_E9E3, r4  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF11F6E  F440              btst    #0, [r4].b
  FFF11F70  210C              bne.b   loc_FFF11F7C  ; XREF OUT: 0xFFF11F7C:loc_FFF11F7C
  FFF11F72  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11F78  F05B              bclr    #3, [r5].b
  FFF11F7A  2E11              bra.b   loc_FFF11F8B  ; XREF OUT: 0xFFF11F8B:loc_FFF11F8B
loc_FFF11F7C:
  ; XREF IN: 0xFFF11F5C(Code_Near_Jump), 0xFFF11F66(Code_Near_Jump), 0xFFF11F70(Code_Near_Jump)
  FFF11F7C  6611              mov.l   #1, r1
loc_FFF11F7E:
  ; XREF IN: 0xFFF11F3C(Code_Near_Jump)
  FFF11F7E  396900            bsr.w   sub_FFF11FE7  ; XREF OUT: 0xFFF11FE7:sub_FFF11FE7
  FFF11F81  0A                bra.s   loc_FFF11F8B  ; XREF OUT: 0xFFF11F8B:loc_FFF11F8B
loc_FFF11F82:
  ; XREF IN: 0xFFF11F54(Code_Near_Jump)
  FFF11F82  FB62362C0000      mov.l   #byte_2C36, r6  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11F88  3C6200            mov.b   #0, 2[r6]
loc_FFF11F8B:
  ; XREF IN: 0xFFF11F31(Code_Near_Jump), 0xFFF11F46(Code_Near_Jump), 0xFFF11F50(Code_Near_Jump), 0xFFF11F7A(Code_Near_Jump), 0xFFF11F81(Code_Near_Jump)
  FFF11F8B  FB62362C0000      mov.l   #byte_2C36, r6  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11F91  B0E5              movu.b  2[r6], r5
  FFF11F93  6105              cmp     #0, r5
  FFF11F95  202E              beq.b   loc_FFF11FC3  ; XREF OUT: 0xFFF11FC3:loc_FFF11FC3
  FFF11F97  0557EFFF          bsr.a   sub_FFF10EEE  ; XREF OUT: 0xFFF10EEE:sub_FFF10EEE
  FFF11F9B  6101              cmp     #0, r1
  FFF11F9D  15                beq.s   loc_FFF11FA2  ; XREF OUT: 0xFFF11FA2:loc_FFF11FA2
  FFF11F9E  05B0F0FF          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
loc_FFF11FA2:
  ; XREF IN: 0xFFF11F9D(Code_Near_Jump)
  FFF11FA2  B0E5              movu.b  2[r6], r5
  FFF11FA4  6115              cmp     #1, r5
  FFF11FA6  1D                bne.s   loc_FFF11FAB  ; XREF OUT: 0xFFF11FAB:loc_FFF11FAB
  FFF11FA7  390504            bsr.w   sub_FFF123AC  ; XREF OUT: 0xFFF123AC:sub_FFF123AC
  FFF11FAA  0C                bra.s   loc_FFF11FAE  ; XREF OUT: 0xFFF11FAE:loc_FFF11FAE
loc_FFF11FAB:
  ; XREF IN: 0xFFF11FA6(Code_Near_Jump)
  FFF11FAB  393803            bsr.w   sub_FFF122E3  ; XREF OUT: 0xFFF122E3:sub_FFF122E3
loc_FFF11FAE:
  ; XREF IN: 0xFFF11FAA(Code_Near_Jump)
  FFF11FAE  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF11FB4  59457D            movu.b  7Dh[r4], r5
  FFF11FB7  6105              cmp     #0, r5
  FFF11FB9  1A                bne.s   loc_FFF11FC3  ; XREF OUT: 0xFFF11FC3:loc_FFF11FC3
  FFF11FBA  B8E5              movu.w  4[r6], r5
  FFF11FBC  6C15              shll    #1, r5
  FFF11FBE  90E5              mov.w   r5, 4[r6]
  FFF11FC0  3F6601            rtsd    #4, r6-r6
loc_FFF11FC3:
  ; XREF IN: 0xFFF11F95(Code_Near_Jump), 0xFFF11FB9(Code_Near_Jump)
  FFF11FC3  3F6601            rtsd    #4, r6-r6
