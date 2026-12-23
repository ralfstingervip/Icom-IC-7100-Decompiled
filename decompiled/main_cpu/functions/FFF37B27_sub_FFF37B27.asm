; ============================================================================
; Function: sub_FFF37B27
; Address:  0xFFF37B27 - 0xFFF37B36 (size=152 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF53E4D (sub_FFF53E4D) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF37B27..0xFFF37B36 ---
sub_FFF37B27:
  ; XREF IN: 0xFFF7FF68(Data_Offset)
  FFF37B27  FB4242B6F9FF      mov.l   #unk_FFF9B642, r4  ; XREF OUT: 0xFFF9B642:unk_FFF9B642
  FFF37B2D  5B15              movu.b  r1, r5
  FFF37B2F  FEC541            movu.b  [r5, r4], r1
  FFF37B32  049CBF01          bra.a   loc_FFF53ACE  ; XREF OUT: 0xFFF53ACE:loc_FFF53ACE
; --- Chunk 0xFFF53ACE..0xFFF53B57 ---
loc_FFF53ACE:
  ; XREF IN: 0xFFF37B32(Code_Near_Jump)
  FFF53ACE  7EA6              push.l  r6
  FFF53AD0  EF16              mov.l   r1, r6
  FFF53AD2  397B03            bsr.w   sub_FFF53E4D  ; XREF OUT: 0xFFF53E4D:sub_FFF53E4D
  FFF53AD5  5B66              movu.b  r6, r6
  FFF53AD7  FB5282D3F8FF      mov.l   #off_FFF8D382, r5  ; XREF OUT: 0xFFF8D382:off_FFF8D382
  FFF53ADD  6C11              shll    #1, r1
  FFF53ADF  7164C1            add     #-3Fh, r6, r4; switch 6 cases
  FFF53AE2  4B15              add     r1, r5
  FFF53AE4  6154              cmp     #5, r4
  FFF53AE6  246A              bgtu.b  def_FFF53AF1; jumptable FFF53AF1 default case  ; XREF OUT: 0xFFF53B50:def_FFF53AF1
  FFF53AE8  FBE267FCF9FF      mov.l   #jpt_FFF53AF1, r14  ; XREF OUT: 0xFFF9FC67:jpt_FFF53AF1
  FFF53AEE  FE44EE            mov.b   [r4, r14], r14
  FFF53AF1  7F4E              bra.l   r14; switch jump  ; XREF OUT: 0xFFF53AF3:loc_FFF53AF3, 0xFFF53AFA:loc_FFF53AFA, 0xFFF53B01:loc_FFF53B01, 0xFFF53B1E:loc_FFF53B1E
loc_FFF53AF3:
  ; XREF IN: 0xFFF53AF1(Code_Near_Jump), 0xFFF9FC67(Data_Offset)
  FFF53AF3  F457              btst    #7, [r5].b; jumptable FFF53AF1 case 63
  FFF53AF5  FCDB52            scgeu.l r5
  FFF53AF8  2E55              bra.b   loc_FFF53B4D  ; XREF OUT: 0xFFF53B4D:loc_FFF53B4D
loc_FFF53AFA:
  ; XREF IN: 0xFFF53AF1(Code_Near_Jump), 0xFFF9FC67(Data_Offset)
  FFF53AFA  F456              btst    #6, [r5].b; jumptable FFF53AF1 case 64
  FFF53AFC  FCDB52            scgeu.l r5
  FFF53AFF  2E24              bra.b   loc_FFF53B23  ; XREF OUT: 0xFFF53B23:loc_FFF53B23
loc_FFF53B01:
  ; XREF IN: 0xFFF53AF1(Code_Near_Jump), 0xFFF9FC67(Data_Offset)
  FFF53B01  F455              btst    #5, [r5].b; jumptable FFF53AF1 case 65
  FFF53B03  FCDB52            scgeu.l r5
  FFF53B06  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53B0C  EF51              mov.l   r5, r1
  FFF53B0E  5845              movu.b  [r4], r5
  FFF53B10  6105              cmp     #0, r5
  FFF53B12  203E              beq.b   def_FFF53AF1; jumptable FFF53AF1 default case  ; XREF OUT: 0xFFF53B50:def_FFF53AF1
  FFF53B14  5A45F405          movu.b  5F4h[r4], r5
  FFF53B18  6105              cmp     #0, r5
  FFF53B1A  2136              bne.b   def_FFF53AF1; jumptable FFF53AF1 default case  ; XREF OUT: 0xFFF53B50:def_FFF53AF1
  FFF53B1C  2E36              bra.b   loc_FFF53B52  ; XREF OUT: 0xFFF53B52:loc_FFF53B52
loc_FFF53B1E:
  ; XREF IN: 0xFFF53AF1(Code_Near_Jump), 0xFFF9FC67(Data_Offset)
  FFF53B1E  F454              btst    #4, [r5].b; jumptable FFF53AF1 case 66
  FFF53B20  FCDB52            scgeu.l r5
loc_FFF53B23:
  ; XREF IN: 0xFFF53AFF(Code_Near_Jump)
  FFF53B23  FB42ECEB0000      mov.l   #byte_EBEC, r4  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53B29  EF51              mov.l   r5, r1
  FFF53B2B  5845              movu.b  [r4], r5
  FFF53B2D  6105              cmp     #0, r5
  FFF53B2F  2021              beq.b   def_FFF53AF1; jumptable FFF53AF1 default case  ; XREF OUT: 0xFFF53B50:def_FFF53AF1
  FFF53B31  2E21              bra.b   loc_FFF53B52  ; XREF OUT: 0xFFF53B52:loc_FFF53B52
loc_FFF53B33:
  ; XREF IN: 0xFFF53AF1(Code_Near_Jump), 0xFFF9FC67(Data_Offset)
  FFF53B33  F453              btst    #3, [r5].b; jumptable FFF53AF1 case 67
  FFF53B35  FCDB52            scgeu.l r5
  FFF53B38  EF51              mov.l   r5, r1
  FFF53B3A  FB52ECEB0000      mov.l   #byte_EBEC, r5  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53B40  F657F305          btst    #7, 5F3h[r5].b
  FFF53B44  210C              bne.b   def_FFF53AF1; jumptable FFF53AF1 default case  ; XREF OUT: 0xFFF53B50:def_FFF53AF1
  FFF53B46  2E0C              bra.b   loc_FFF53B52  ; XREF OUT: 0xFFF53B52:loc_FFF53B52
loc_FFF53B48:
  ; XREF IN: 0xFFF53AF1(Code_Near_Jump), 0xFFF9FC67(Data_Offset)
  FFF53B48  F452              btst    #2, [r5].b; jumptable FFF53AF1 case 68
  FFF53B4A  FCDB52            scgeu.l r5
loc_FFF53B4D:
  ; XREF IN: 0xFFF53AF8(Code_Near_Jump)
  FFF53B4D  EF51              mov.l   r5, r1
  FFF53B4F  0B                bra.s   loc_FFF53B52  ; XREF OUT: 0xFFF53B52:loc_FFF53B52
def_FFF53AF1:
  ; XREF IN: 0xFFF53AE6(Code_Near_Jump), 0xFFF53B12(Code_Near_Jump), 0xFFF53B1A(Code_Near_Jump), 0xFFF53B2F(Code_Near_Jump), 0xFFF53B44(Code_Near_Jump)
  FFF53B50  6611              mov.l   #1, r1; jumptable FFF53AF1 default case
loc_FFF53B52:
  ; XREF IN: 0xFFF53B1C(Code_Near_Jump), 0xFFF53B31(Code_Near_Jump), 0xFFF53B46(Code_Near_Jump), 0xFFF53B4F(Code_Near_Jump)
  FFF53B52  5B11              movu.b  r1, r1
  FFF53B54  3F6601            rtsd    #4, r6-r6
