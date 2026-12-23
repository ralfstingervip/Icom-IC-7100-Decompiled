; ============================================================================
; Function: sub_FFF02E13
; Address:  0xFFF02E13 - 0xFFF02EA8 (size=149 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3939C (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF393B0 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF394AF (sub_FFF3949C) [Code_Near_Call]
;   <- 0xFFF3958E (sub_FFF3953F) [Code_Near_Call]
; ============================================================================

sub_FFF02E13:
  ; XREF IN: 0xFFF3939C(Code_Near_Call), 0xFFF393B0(Code_Near_Call), 0xFFF394AF(Code_Near_Call), 0xFFF3958E(Code_Near_Call)
  FFF02E13  6E25              pushm   r2-r5
  FFF02E15  7FB8              clrpsw  i
loc_FFF02E17:
  ; XREF IN: 0xFFF02E1C(Code_Near_Jump)
  FFF02E17  FD6A04            mvfc    psw, r4
  FFF02E1A  7D04              btst    #10h, r4
  FFF02E1C  21FB              bne.b   loc_FFF02E17  ; XREF OUT: 0xFFF02E17:loc_FFF02E17
  FFF02E1E  FB4E26C008        mov.l   #byte_8C026, r4  ; XREF OUT: 0x0008C026:byte_8C026
  FFF02E23  5845              movu.b  [r4], r5
  FFF02E25  FB2E06C008        mov.l   #byte_8C006, r2  ; XREF OUT: 0x0008C006:byte_8C006
  FFF02E2A  5823              movu.b  [r2], r3
  FFF02E2C  03                nop
  FFF02E2D  03                nop
  FFF02E2E  03                nop
  FFF02E2F  03                nop
  FFF02E30  03                nop
  FFF02E31  03                nop
  FFF02E32  03                nop
  FFF02E33  03                nop
  FFF02E34  03                nop
  FFF02E35  03                nop
  FFF02E36  03                nop
  FFF02E37  03                nop
  FFF02E38  03                nop
  FFF02E39  03                nop
  FFF02E3A  03                nop
  FFF02E3B  03                nop
  FFF02E3C  03                nop
  FFF02E3D  03                nop
  FFF02E3E  03                nop
  FFF02E3F  03                nop
  FFF02E40  03                nop
  FFF02E41  03                nop
  FFF02E42  03                nop
  FFF02E43  03                nop
  FFF02E44  03                nop
  FFF02E45  03                nop
  FFF02E46  03                nop
  FFF02E47  03                nop
  FFF02E48  03                nop
  FFF02E49  03                nop
  FFF02E4A  03                nop
  FFF02E4B  03                nop
  FFF02E4C  03                nop
  FFF02E4D  03                nop
  FFF02E4E  03                nop
  FFF02E4F  03                nop
  FFF02E50  03                nop
  FFF02E51  03                nop
  FFF02E52  03                nop
  FFF02E53  03                nop
  FFF02E54  03                nop
  FFF02E55  03                nop
  FFF02E56  03                nop
  FFF02E57  03                nop
  FFF02E58  03                nop
  FFF02E59  03                nop
  FFF02E5A  03                nop
  FFF02E5B  03                nop
  FFF02E5C  03                nop
  FFF02E5D  03                nop
  FFF02E5E  03                nop
  FFF02E5F  03                nop
  FFF02E60  03                nop
  FFF02E61  03                nop
  FFF02E62  03                nop
  FFF02E63  03                nop
  FFF02E64  03                nop
  FFF02E65  03                nop
  FFF02E66  03                nop
  FFF02E67  7835              bset    #3, r5
  FFF02E69  C345              mov.b   r5, [r4]
  FFF02E6B  03                nop
  FFF02E6C  03                nop
  FFF02E6D  03                nop
  FFF02E6E  03                nop
  FFF02E6F  03                nop
  FFF02E70  03                nop
  FFF02E71  03                nop
  FFF02E72  03                nop
  FFF02E73  03                nop
  FFF02E74  03                nop
  FFF02E75  03                nop
  FFF02E76  03                nop
  FFF02E77  03                nop
  FFF02E78  03                nop
  FFF02E79  03                nop
  FFF02E7A  03                nop
  FFF02E7B  03                nop
  FFF02E7C  03                nop
  FFF02E7D  03                nop
  FFF02E7E  03                nop
  FFF02E7F  03                nop
  FFF02E80  03                nop
  FFF02E81  03                nop
  FFF02E82  03                nop
  FFF02E83  03                nop
  FFF02E84  03                nop
  FFF02E85  03                nop
  FFF02E86  03                nop
  FFF02E87  03                nop
  FFF02E88  03                nop
  FFF02E89  03                nop
  FFF02E8A  03                nop
  FFF02E8B  03                nop
  FFF02E8C  03                nop
  FFF02E8D  03                nop
  FFF02E8E  03                nop
  FFF02E8F  03                nop
  FFF02E90  03                nop
  FFF02E91  03                nop
  FFF02E92  03                nop
  FFF02E93  03                nop
  FFF02E94  03                nop
  FFF02E95  03                nop
  FFF02E96  03                nop
  FFF02E97  03                nop
  FFF02E98  03                nop
  FFF02E99  03                nop
  FFF02E9A  03                nop
  FFF02E9B  03                nop
  FFF02E9C  03                nop
  FFF02E9D  03                nop
  FFF02E9E  03                nop
  FFF02E9F  7A35              bclr    #3, r5
  FFF02EA1  C345              mov.b   r5, [r4]
  FFF02EA3  7FA8              setpsw  i
  FFF02EA5  6F25              popm    r2-r5
  FFF02EA7  02                rts
