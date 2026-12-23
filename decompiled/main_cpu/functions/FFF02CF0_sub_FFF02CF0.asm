; ============================================================================
; Function: sub_FFF02CF0
; Address:  0xFFF02CF0 - 0xFFF02D76 (size=134 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF3936D (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF393A0 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF393B4 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF39451 (sub_FFF39438) [Code_Near_Call]
;   <- 0xFFF3947B (sub_FFF39460) [Code_Near_Jump]
;   <- 0xFFF39498 (sub_FFF3947F) [Code_Near_Jump]
;   <- 0xFFF394B3 (sub_FFF3949C) [Code_Near_Call]
;   <- 0xFFF394DB (sub_FFF394BC) [Code_Near_Jump]
;   <- 0xFFF394FD (sub_FFF394DF) [Code_Near_Jump]
;   <- 0xFFF39512 (sub_FFF39501) [Code_Near_Jump]
;   <- 0xFFF39592 (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF3968E (sub_FFF39626) [Code_Near_Call]
; ============================================================================

sub_FFF02CF0:
  ; XREF IN: 0xFFF3936D(Code_Near_Call), 0xFFF393A0(Code_Near_Call), 0xFFF393B4(Code_Near_Call), 0xFFF39451(Code_Near_Call), 0xFFF3947B(Code_Near_Jump), 0xFFF39498(Code_Near_Jump), 0xFFF394B3(Code_Near_Call), 0xFFF394DB(Code_Near_Jump), ... (+4)
  FFF02CF0  6E25              pushm   r2-r5
  FFF02CF2  7FB8              clrpsw  i
loc_FFF02CF4:
  ; XREF IN: 0xFFF02CF9(Code_Near_Jump)
  FFF02CF4  FD6A04            mvfc    psw, r4
  FFF02CF7  7D04              btst    #10h, r4
  FFF02CF9  21FB              bne.b   loc_FFF02CF4  ; XREF OUT: 0xFFF02CF4:loc_FFF02CF4
  FFF02CFB  FB4E26C008        mov.l   #byte_8C026, r4  ; XREF OUT: 0x0008C026:byte_8C026
  FFF02D00  5845              movu.b  [r4], r5
  FFF02D02  FB2E06C008        mov.l   #byte_8C006, r2  ; XREF OUT: 0x0008C006:byte_8C006
  FFF02D07  5823              movu.b  [r2], r3
  FFF02D09  7A45              bclr    #4, r5
  FFF02D0B  C345              mov.b   r5, [r4]
  FFF02D0D  7843              bset    #4, r3
  FFF02D0F  C323              mov.b   r3, [r2]
  FFF02D11  03                nop
  FFF02D12  03                nop
  FFF02D13  03                nop
  FFF02D14  03                nop
  FFF02D15  03                nop
  FFF02D16  03                nop
  FFF02D17  03                nop
  FFF02D18  03                nop
  FFF02D19  03                nop
  FFF02D1A  03                nop
  FFF02D1B  03                nop
  FFF02D1C  03                nop
  FFF02D1D  03                nop
  FFF02D1E  03                nop
  FFF02D1F  03                nop
  FFF02D20  03                nop
  FFF02D21  03                nop
  FFF02D22  03                nop
  FFF02D23  03                nop
  FFF02D24  03                nop
  FFF02D25  03                nop
  FFF02D26  03                nop
  FFF02D27  03                nop
  FFF02D28  03                nop
  FFF02D29  03                nop
  FFF02D2A  03                nop
  FFF02D2B  03                nop
  FFF02D2C  03                nop
  FFF02D2D  03                nop
  FFF02D2E  03                nop
  FFF02D2F  03                nop
  FFF02D30  03                nop
  FFF02D31  03                nop
  FFF02D32  03                nop
  FFF02D33  03                nop
  FFF02D34  03                nop
  FFF02D35  03                nop
  FFF02D36  03                nop
  FFF02D37  03                nop
  FFF02D38  03                nop
  FFF02D39  03                nop
  FFF02D3A  03                nop
  FFF02D3B  03                nop
  FFF02D3C  03                nop
  FFF02D3D  03                nop
  FFF02D3E  03                nop
  FFF02D3F  03                nop
  FFF02D40  03                nop
  FFF02D41  03                nop
  FFF02D42  03                nop
  FFF02D43  03                nop
  FFF02D44  03                nop
  FFF02D45  03                nop
  FFF02D46  03                nop
  FFF02D47  03                nop
  FFF02D48  7835              bset    #3, r5
  FFF02D4A  C345              mov.b   r5, [r4]
  FFF02D4C  03                nop
  FFF02D4D  03                nop
  FFF02D4E  03                nop
  FFF02D4F  03                nop
  FFF02D50  03                nop
  FFF02D51  03                nop
  FFF02D52  03                nop
  FFF02D53  03                nop
  FFF02D54  03                nop
  FFF02D55  03                nop
  FFF02D56  03                nop
  FFF02D57  03                nop
  FFF02D58  03                nop
  FFF02D59  03                nop
  FFF02D5A  03                nop
  FFF02D5B  03                nop
  FFF02D5C  03                nop
  FFF02D5D  03                nop
  FFF02D5E  03                nop
  FFF02D5F  03                nop
  FFF02D60  03                nop
  FFF02D61  03                nop
  FFF02D62  03                nop
  FFF02D63  03                nop
  FFF02D64  03                nop
  FFF02D65  03                nop
  FFF02D66  03                nop
  FFF02D67  03                nop
  FFF02D68  03                nop
  FFF02D69  03                nop
  FFF02D6A  03                nop
  FFF02D6B  03                nop
  FFF02D6C  03                nop
  FFF02D6D  7A43              bclr    #4, r3
  FFF02D6F  C323              mov.b   r3, [r2]
  FFF02D71  7FA8              setpsw  i
  FFF02D73  6F25              popm    r2-r5
  FFF02D75  02                rts
