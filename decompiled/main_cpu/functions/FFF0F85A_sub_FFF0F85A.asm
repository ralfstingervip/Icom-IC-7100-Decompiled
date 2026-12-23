; ============================================================================
; Function: sub_FFF0F85A
; Address:  0xFFF0F85A - 0xFFF0F91E (size=196 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F795 (sub_FFF0F487) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF0FA48 (sub_FFF0FA48) [Code_Near_Call]
;   -> 0xFFF10760 (sub_FFF10760) [Code_Near_Call]
;   -> 0xFFF1078A (sub_FFF1078A) [Code_Near_Call]
;   -> 0xFFF3A1F7 (sub_FFF3A1F7) [Code_Near_Call]
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0FABC (sub_FFF0FABC) [Code_Near_Call]
;   -> 0xFFF0F91E (sub_FFF0F91E) [Code_Near_Call]
;   -> 0xFFF0F940 (sub_FFF0F940) [Code_Near_Call]
; ============================================================================

sub_FFF0F85A:
  ; XREF IN: 0xFFF0F795(Code_Near_Call)
  FFF0F85A  6E69              pushm   r6-r9
  FFF0F85C  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0F862  EF19              mov.l   r1, r9
  FFF0F864  F5474A            btst    #7, 4Ah[r4].b
  FFF0F867  3BB400            bne.w   loc_FFF0F91B  ; XREF OUT: 0xFFF0F91B:loc_FFF0F91B
  FFF0F86A  39DE01            bsr.w   sub_FFF0FA48  ; XREF OUT: 0xFFF0FA48:sub_FFF0FA48
  FFF0F86D  6101              cmp     #0, r1
  FFF0F86F  3BAC00            bne.w   loc_FFF0F91B  ; XREF OUT: 0xFFF0F91B:loc_FFF0F91B
  FFF0F872  39EE0E            bsr.w   sub_FFF10760  ; XREF OUT: 0xFFF10760:sub_FFF10760
  FFF0F875  6101              cmp     #0, r1
  FFF0F877  3BA400            bne.w   loc_FFF0F91B  ; XREF OUT: 0xFFF0F91B:loc_FFF0F91B
  FFF0F87A  39100F            bsr.w   sub_FFF1078A  ; XREF OUT: 0xFFF1078A:sub_FFF1078A
  FFF0F87D  6101              cmp     #0, r1
  FFF0F87F  3B9C00            bne.w   loc_FFF0F91B  ; XREF OUT: 0xFFF0F91B:loc_FFF0F91B
  FFF0F882  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0F888  F54732            btst    #7, 32h[r4].b
  FFF0F88B  2020              beq.b   loc_FFF0F8AB  ; XREF OUT: 0xFFF0F8AB:loc_FFF0F8AB
  FFF0F88D  056AA902          bsr.a   sub_FFF3A1F7  ; XREF OUT: 0xFFF3A1F7:sub_FFF3A1F7
  FFF0F891  6101              cmp     #0, r1
  FFF0F893  2018              beq.b   loc_FFF0F8AB  ; XREF OUT: 0xFFF0F8AB:loc_FFF0F8AB
  FFF0F895  6671              mov.l   #7, r1
  FFF0F897  391F15            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0F89A  391F15            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0F89D  395115            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0F8A0  6101              cmp     #0, r1
  FFF0F8A2  2079              beq.b   loc_FFF0F91B  ; XREF OUT: 0xFFF0F91B:loc_FFF0F91B
  FFF0F8A4  0541A602          bsr.a   sub_FFF39EE5  ; XREF OUT: 0xFFF39EE5:sub_FFF39EE5
  FFF0F8A8  3F6904            rtsd    #10h, r6-r9
loc_FFF0F8AB:
  ; XREF IN: 0xFFF0F88B(Code_Near_Jump), 0xFFF0F893(Code_Near_Jump)
  FFF0F8AB  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0F8B1  F457              btst    #7, [r5].b
  FFF0F8B3  2168              bne.b   loc_FFF0F91B  ; XREF OUT: 0xFFF0F91B:loc_FFF0F91B
  FFF0F8B5  057FF002          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF0F8B9  0559F102          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF0F8BD  6611              mov.l   #1, r1
  FFF0F8BF  39FD01            bsr.w   sub_FFF0FABC  ; XREF OUT: 0xFFF0FABC:sub_FFF0FABC
  FFF0F8C2  FDC218            shll    #2, r1, r8
  FFF0F8C5  FB321C84F9FF      mov.l   #unk_FFF9841C, r3  ; XREF OUT: 0xFFF9841C:unk_FFF9841C
  FFF0F8CB  EF17              mov.l   r1, r7
  FFF0F8CD  FEC831            movu.b  [r8, r3], r1
  FFF0F8D0  39E614            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0F8D3  EF16              mov.l   r1, r6
  FFF0F8D5  6117              cmp     #1, r7
  FFF0F8D7  2A1A              bgt.b   loc_FFF0F8F1  ; XREF OUT: 0xFFF0F8F1:loc_FFF0F8F1
  FFF0F8D9  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0F8DF  F445              btst    #5, [r4].b
  FFF0F8E1  2010              beq.b   loc_FFF0F8F1  ; XREF OUT: 0xFFF0F8F1:loc_FFF0F8F1
  FFF0F8E3  FB12C1D50000      mov.l   #byte_D5C1, r1  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0F8E9  393500            bsr.w   sub_FFF0F91E  ; XREF OUT: 0xFFF0F91E:sub_FFF0F91E
  FFF0F8EC  6101              cmp     #0, r1
  FFF0F8EE  13                beq.s   loc_FFF0F8F1  ; XREF OUT: 0xFFF0F8F1:loc_FFF0F8F1
  FFF0F8EF  6C26              shll    #2, r6
loc_FFF0F8F1:
  ; XREF IN: 0xFFF0F8D7(Code_Near_Jump), 0xFFF0F8E1(Code_Near_Jump), 0xFFF0F8EE(Code_Near_Jump)
  FFF0F8F1  5B61              movu.b  r6, r1
  FFF0F8F3  39C614            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0F8F6  39F814            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0F8F9  6101              cmp     #0, r1
  FFF0F8FB  2020              beq.b   loc_FFF0F91B  ; XREF OUT: 0xFFF0F91B:loc_FFF0F91B
  FFF0F8FD  FB425A8D0000      mov.l   #byte_8D5A, r4  ; XREF OUT: 0x00008D5A:byte_8D5A
  FFF0F903  5845              movu.b  [r4], r5
  FFF0F905  6105              cmp     #0, r5
  FFF0F907  1C                bne.s   loc_FFF0F90B  ; XREF OUT: 0xFFF0F90B:loc_FFF0F90B
  FFF0F908  6605              mov.l   #0, r5
  FFF0F90A  0B                bra.s   loc_FFF0F90D  ; XREF OUT: 0xFFF0F90D:loc_FFF0F90D
loc_FFF0F90B:
  ; XREF IN: 0xFFF0F907(Code_Near_Jump)
  FFF0F90B  5B95              movu.b  r9, r5
loc_FFF0F90D:
  ; XREF IN: 0xFFF0F90A(Code_Near_Jump)
  FFF0F90D  4B58              add     r5, r8
  FFF0F90F  FB321D84F9FF      mov.l   #unk_FFF9841D, r3  ; XREF OUT: 0xFFF9841D:unk_FFF9841D
  FFF0F915  FEC831            movu.b  [r8, r3], r1
  FFF0F918  392800            bsr.w   sub_FFF0F940  ; XREF OUT: 0xFFF0F940:sub_FFF0F940
loc_FFF0F91B:
  ; XREF IN: 0xFFF0F867(Code_Near_Jump), 0xFFF0F86F(Code_Near_Jump), 0xFFF0F877(Code_Near_Jump), 0xFFF0F87F(Code_Near_Jump), 0xFFF0F8A2(Code_Near_Jump), 0xFFF0F8B3(Code_Near_Jump), 0xFFF0F8FB(Code_Near_Jump)
  FFF0F91B  3F6904            rtsd    #10h, r6-r9
