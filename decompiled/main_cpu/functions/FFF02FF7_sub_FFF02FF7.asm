; ============================================================================
; Function: sub_FFF02FF7
; Address:  0xFFF02FF7 - 0xFFF030C5 (size=206 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF39396 (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF393AA (sub_FFF39314) [Code_Near_Call]
;   <- 0xFFF394A9 (sub_FFF3949C) [Code_Near_Call]
;   <- 0xFFF3954C (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF39556 (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF39560 (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF3956A (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF39574 (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF3957E (sub_FFF3953F) [Code_Near_Call]
;   <- 0xFFF39588 (sub_FFF3953F) [Code_Near_Call]
; ============================================================================

sub_FFF02FF7:
  ; XREF IN: 0xFFF39396(Code_Near_Call), 0xFFF393AA(Code_Near_Call), 0xFFF394A9(Code_Near_Call), 0xFFF3954C(Code_Near_Call), 0xFFF39556(Code_Near_Call), 0xFFF39560(Code_Near_Call), 0xFFF3956A(Code_Near_Call), 0xFFF39574(Code_Near_Call), ... (+2)
  FFF02FF7  6E28              pushm   r2-r8
  FFF02FF9  7FB8              clrpsw  i
loc_FFF02FFB:
  ; XREF IN: 0xFFF03000(Code_Near_Jump)
  FFF02FFB  FD6A04            mvfc    psw, r4
  FFF02FFE  7D04              btst    #10h, r4
  FFF03000  21FB              bne.b   loc_FFF02FFB  ; XREF OUT: 0xFFF02FFB:loc_FFF02FFB
  FFF03002  FB6E46C008        mov.l   #byte_8C046, r6  ; XREF OUT: 0x0008C046:byte_8C046
  FFF03007  FB4E26C008        mov.l   #byte_8C026, r4  ; XREF OUT: 0x0008C026:byte_8C026
  FFF0300C  5845              movu.b  [r4], r5
  FFF0300E  FB2E06C008        mov.l   #byte_8C006, r2  ; XREF OUT: 0x0008C006:byte_8C006
  FFF03013  5823              movu.b  [r2], r3
  FFF03015  6688              mov.l   #8, r8
loc_FFF03017:
  ; XREF IN: 0xFFF03097(Code_Near_Jump)
  FFF03017  03                nop
  FFF03018  03                nop
  FFF03019  03                nop
  FFF0301A  03                nop
  FFF0301B  03                nop
  FFF0301C  03                nop
  FFF0301D  03                nop
  FFF0301E  03                nop
  FFF0301F  03                nop
  FFF03020  03                nop
  FFF03021  03                nop
  FFF03022  03                nop
  FFF03023  03                nop
  FFF03024  03                nop
  FFF03025  03                nop
  FFF03026  03                nop
  FFF03027  03                nop
  FFF03028  03                nop
  FFF03029  03                nop
  FFF0302A  03                nop
  FFF0302B  03                nop
  FFF0302C  03                nop
  FFF0302D  03                nop
  FFF0302E  03                nop
  FFF0302F  03                nop
  FFF03030  03                nop
  FFF03031  03                nop
  FFF03032  03                nop
  FFF03033  03                nop
  FFF03034  03                nop
  FFF03035  03                nop
  FFF03036  03                nop
  FFF03037  03                nop
  FFF03038  03                nop
  FFF03039  03                nop
  FFF0303A  03                nop
  FFF0303B  03                nop
  FFF0303C  03                nop
  FFF0303D  03                nop
  FFF0303E  03                nop
  FFF0303F  03                nop
  FFF03040  03                nop
  FFF03041  03                nop
  FFF03042  03                nop
  FFF03043  03                nop
  FFF03044  03                nop
  FFF03045  03                nop
  FFF03046  03                nop
  FFF03047  03                nop
  FFF03048  03                nop
  FFF03049  03                nop
  FFF0304A  03                nop
  FFF0304B  03                nop
  FFF0304C  03                nop
  FFF0304D  03                nop
  FFF0304E  03                nop
  FFF0304F  03                nop
  FFF03050  03                nop
  FFF03051  03                nop
  FFF03052  03                nop
  FFF03053  03                nop
  FFF03054  7835              bset    #3, r5
  FFF03056  C345              mov.b   r5, [r4]
  FFF03058  5867              movu.b  [r6], r7
  FFF0305A  7C47              btst    #4, r7
  FFF0305C  FDE821            bmgeu   #8, r1
  FFF0305F  FD6C11            rotr    #1, r1
  FFF03062  03                nop
  FFF03063  03                nop
  FFF03064  03                nop
  FFF03065  03                nop
  FFF03066  03                nop
  FFF03067  03                nop
  FFF03068  03                nop
  FFF03069  03                nop
  FFF0306A  03                nop
  FFF0306B  03                nop
  FFF0306C  03                nop
  FFF0306D  03                nop
  FFF0306E  03                nop
  FFF0306F  03                nop
  FFF03070  03                nop
  FFF03071  03                nop
  FFF03072  03                nop
  FFF03073  03                nop
  FFF03074  03                nop
  FFF03075  03                nop
  FFF03076  03                nop
  FFF03077  03                nop
  FFF03078  03                nop
  FFF03079  03                nop
  FFF0307A  03                nop
  FFF0307B  03                nop
  FFF0307C  03                nop
  FFF0307D  03                nop
  FFF0307E  03                nop
  FFF0307F  03                nop
  FFF03080  03                nop
  FFF03081  03                nop
  FFF03082  03                nop
  FFF03083  03                nop
  FFF03084  03                nop
  FFF03085  03                nop
  FFF03086  03                nop
  FFF03087  03                nop
  FFF03088  03                nop
  FFF03089  03                nop
  FFF0308A  03                nop
  FFF0308B  03                nop
  FFF0308C  03                nop
  FFF0308D  03                nop
  FFF0308E  7A35              bclr    #3, r5
  FFF03090  C345              mov.b   r5, [r4]
  FFF03092  03                nop
  FFF03093  03                nop
  FFF03094  03                nop
  FFF03095  6018              sub     #1, r8
  FFF03097  2180              bne.b   loc_FFF03017  ; XREF OUT: 0xFFF03017:loc_FFF03017
  FFF03099  03                nop
  FFF0309A  03                nop
  FFF0309B  03                nop
  FFF0309C  03                nop
  FFF0309D  03                nop
  FFF0309E  03                nop
  FFF0309F  03                nop
  FFF030A0  03                nop
  FFF030A1  03                nop
  FFF030A2  03                nop
  FFF030A3  03                nop
  FFF030A4  03                nop
  FFF030A5  03                nop
  FFF030A6  03                nop
  FFF030A7  03                nop
  FFF030A8  03                nop
  FFF030A9  03                nop
  FFF030AA  03                nop
  FFF030AB  03                nop
  FFF030AC  03                nop
  FFF030AD  03                nop
  FFF030AE  03                nop
  FFF030AF  03                nop
  FFF030B0  03                nop
  FFF030B1  03                nop
  FFF030B2  03                nop
  FFF030B3  03                nop
  FFF030B4  03                nop
  FFF030B5  03                nop
  FFF030B6  03                nop
  FFF030B7  03                nop
  FFF030B8  03                nop
  FFF030B9  03                nop
  FFF030BA  03                nop
  FFF030BB  03                nop
  FFF030BC  03                nop
  FFF030BD  03                nop
  FFF030BE  5B11              movu.b  r1, r1
  FFF030C0  7FA8              setpsw  i
  FFF030C2  6F28              popm    r2-r8
  FFF030C4  02                rts
