; ============================================================================
; Function: sub_FFF54F43
; Address:  0xFFF54F43 - 0xFFF54F6F (size=44 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF4B02F (sub_FFF4B029) [Code_Near_Call]
;   <- 0xFFF4F3CA (sub_FFF4F3B3) [Code_Near_Call]
;   <- 0xFFF50106 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50272 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50350 (sub_FFF50320) [Code_Near_Call]
;   <- 0xFFF54EAA (sub_FFF54EA6) [Code_Near_Call]
; ============================================================================

sub_FFF54F43:
  ; XREF IN: 0xFFF4B02F(Code_Near_Call), 0xFFF4F3CA(Code_Near_Call), 0xFFF50106(Code_Near_Call), 0xFFF50272(Code_Near_Call), 0xFFF50350(Code_Near_Call), 0xFFF54EAA(Code_Near_Call)
  FFF54F43  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF54F49  59456F            movu.b  6Fh[r4], r5
  FFF54F4C  6601              mov.l   #0, r1
  FFF54F4E  6115              cmp     #1, r5
  FFF54F50  211E              bne.b   loc_FFF54F6E  ; XREF OUT: 0xFFF54F6E:loc_FFF54F6E
  FFF54F52  FB4210E90000      mov.l   #byte_E910, r4  ; XREF OUT: 0x0000E910:byte_E910
  FFF54F58  5845              movu.b  [r4], r5
  FFF54F5A  6125              cmp     #2, r5
  FFF54F5C  15                beq.s   loc_FFF54F61  ; XREF OUT: 0xFFF54F61:loc_FFF54F61
  FFF54F5D  6105              cmp     #0, r5
  FFF54F5F  210F              bne.b   loc_FFF54F6E  ; XREF OUT: 0xFFF54F6E:loc_FFF54F6E
loc_FFF54F61:
  ; XREF IN: 0xFFF54F5C(Code_Near_Jump)
  FFF54F61  FB4214E90000      mov.l   #byte_E914, r4  ; XREF OUT: 0x0000E914:byte_E914
  FFF54F67  5845              movu.b  [r4], r5
  FFF54F69  6135              cmp     #3, r5
  FFF54F6B  1B                bne.s   loc_FFF54F6E  ; XREF OUT: 0xFFF54F6E:loc_FFF54F6E
  FFF54F6C  6611              mov.l   #1, r1
loc_FFF54F6E:
  ; XREF IN: 0xFFF54F50(Code_Near_Jump), 0xFFF54F5F(Code_Near_Jump), 0xFFF54F6B(Code_Near_Jump)
  FFF54F6E  02                rts
