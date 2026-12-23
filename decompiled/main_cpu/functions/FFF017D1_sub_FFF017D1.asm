; ============================================================================
; Function: sub_FFF017D1
; Address:  0xFFF017D1 - 0xFFF01BDD (size=1036 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1386E (sub_FFF13837) [Code_Near_Call]
; ============================================================================

sub_FFF017D1:
  ; XREF IN: 0xFFF1386E(Code_Near_Call)
  FFF017D1  6E23              pushm   r2-r3
  FFF017D3  FB2E28C008        mov.l   #byte_8C028, r2  ; XREF OUT: 0x0008C028:byte_8C028
  FFF017D8  5823              movu.b  [r2], r3
  FFF017DA  FD6E11            rotl    #1, r1
  FFF017DD  FDE123            bmgeu   #1, r3
  FFF017E0  7A03              bclr    #0, r3
  FFF017E2  C323              mov.b   r3, [r2]
  FFF017E4  03                nop
  FFF017E5  03                nop
  FFF017E6  03                nop
  FFF017E7  03                nop
  FFF017E8  03                nop
  FFF017E9  03                nop
  FFF017EA  03                nop
  FFF017EB  03                nop
  FFF017EC  03                nop
  FFF017ED  03                nop
  FFF017EE  7803              bset    #0, r3
  FFF017F0  C323              mov.b   r3, [r2]
  FFF017F2  03                nop
  FFF017F3  03                nop
  FFF017F4  03                nop
  FFF017F5  03                nop
  FFF017F6  03                nop
  FFF017F7  03                nop
  FFF017F8  03                nop
  FFF017F9  03                nop
  FFF017FA  FD6E11            rotl    #1, r1
  FFF017FD  FDE123            bmgeu   #1, r3
  FFF01800  7A03              bclr    #0, r3
  FFF01802  C323              mov.b   r3, [r2]
  FFF01804  03                nop
  FFF01805  03                nop
  FFF01806  03                nop
  FFF01807  03                nop
  FFF01808  03                nop
  FFF01809  03                nop
  FFF0180A  03                nop
  FFF0180B  03                nop
  FFF0180C  03                nop
  FFF0180D  03                nop
  FFF0180E  7803              bset    #0, r3
  FFF01810  C323              mov.b   r3, [r2]
  FFF01812  03                nop
  FFF01813  03                nop
  FFF01814  03                nop
  FFF01815  03                nop
  FFF01816  03                nop
  FFF01817  03                nop
  FFF01818  03                nop
  FFF01819  03                nop
  FFF0181A  FD6E11            rotl    #1, r1
  FFF0181D  FDE123            bmgeu   #1, r3
  FFF01820  7A03              bclr    #0, r3
  FFF01822  C323              mov.b   r3, [r2]
  FFF01824  03                nop
  FFF01825  03                nop
  FFF01826  03                nop
  FFF01827  03                nop
  FFF01828  03                nop
  FFF01829  03                nop
  FFF0182A  03                nop
  FFF0182B  03                nop
  FFF0182C  03                nop
  FFF0182D  03                nop
  FFF0182E  7803              bset    #0, r3
  FFF01830  C323              mov.b   r3, [r2]
  FFF01832  03                nop
  FFF01833  03                nop
  FFF01834  03                nop
  FFF01835  03                nop
  FFF01836  03                nop
  FFF01837  03                nop
  FFF01838  03                nop
  FFF01839  03                nop
  FFF0183A  FD6E11            rotl    #1, r1
  FFF0183D  FDE123            bmgeu   #1, r3
  FFF01840  7A03              bclr    #0, r3
  FFF01842  C323              mov.b   r3, [r2]
  FFF01844  03                nop
  FFF01845  03                nop
  FFF01846  03                nop
  FFF01847  03                nop
  FFF01848  03                nop
  FFF01849  03                nop
  FFF0184A  03                nop
  FFF0184B  03                nop
  FFF0184C  03                nop
  FFF0184D  03                nop
  FFF0184E  7803              bset    #0, r3
  FFF01850  C323              mov.b   r3, [r2]
  FFF01852  03                nop
  FFF01853  03                nop
  FFF01854  03                nop
  FFF01855  03                nop
  FFF01856  03                nop
  FFF01857  03                nop
  FFF01858  03                nop
  FFF01859  03                nop
  FFF0185A  FD6E11            rotl    #1, r1
  FFF0185D  FDE123            bmgeu   #1, r3
  FFF01860  7A03              bclr    #0, r3
  FFF01862  C323              mov.b   r3, [r2]
  FFF01864  03                nop
  FFF01865  03                nop
  FFF01866  03                nop
  FFF01867  03                nop
  FFF01868  03                nop
  FFF01869  03                nop
  FFF0186A  03                nop
  FFF0186B  03                nop
  FFF0186C  03                nop
  FFF0186D  03                nop
  FFF0186E  7803              bset    #0, r3
  FFF01870  C323              mov.b   r3, [r2]
  FFF01872  03                nop
  FFF01873  03                nop
  FFF01874  03                nop
  FFF01875  03                nop
  FFF01876  03                nop
  FFF01877  03                nop
  FFF01878  03                nop
  FFF01879  03                nop
  FFF0187A  FD6E11            rotl    #1, r1
  FFF0187D  FDE123            bmgeu   #1, r3
  FFF01880  7A03              bclr    #0, r3
  FFF01882  C323              mov.b   r3, [r2]
  FFF01884  03                nop
  FFF01885  03                nop
  FFF01886  03                nop
  FFF01887  03                nop
  FFF01888  03                nop
  FFF01889  03                nop
  FFF0188A  03                nop
  FFF0188B  03                nop
  FFF0188C  03                nop
  FFF0188D  03                nop
  FFF0188E  7803              bset    #0, r3
  FFF01890  C323              mov.b   r3, [r2]
  FFF01892  03                nop
  FFF01893  03                nop
  FFF01894  03                nop
  FFF01895  03                nop
  FFF01896  03                nop
  FFF01897  03                nop
  FFF01898  03                nop
  FFF01899  03                nop
  FFF0189A  FD6E11            rotl    #1, r1
  FFF0189D  FDE123            bmgeu   #1, r3
  FFF018A0  7A03              bclr    #0, r3
  FFF018A2  C323              mov.b   r3, [r2]
  FFF018A4  03                nop
  FFF018A5  03                nop
  FFF018A6  03                nop
  FFF018A7  03                nop
  FFF018A8  03                nop
  FFF018A9  03                nop
  FFF018AA  03                nop
  FFF018AB  03                nop
  FFF018AC  03                nop
  FFF018AD  03                nop
  FFF018AE  7803              bset    #0, r3
  FFF018B0  C323              mov.b   r3, [r2]
  FFF018B2  03                nop
  FFF018B3  03                nop
  FFF018B4  03                nop
  FFF018B5  03                nop
  FFF018B6  03                nop
  FFF018B7  03                nop
  FFF018B8  03                nop
  FFF018B9  03                nop
  FFF018BA  FD6E11            rotl    #1, r1
  FFF018BD  FDE123            bmgeu   #1, r3
  FFF018C0  7A03              bclr    #0, r3
  FFF018C2  C323              mov.b   r3, [r2]
  FFF018C4  03                nop
  FFF018C5  03                nop
  FFF018C6  03                nop
  FFF018C7  03                nop
  FFF018C8  03                nop
  FFF018C9  03                nop
  FFF018CA  03                nop
  FFF018CB  03                nop
  FFF018CC  03                nop
  FFF018CD  03                nop
  FFF018CE  7803              bset    #0, r3
  FFF018D0  C323              mov.b   r3, [r2]
  FFF018D2  03                nop
  FFF018D3  03                nop
  FFF018D4  03                nop
  FFF018D5  03                nop
  FFF018D6  03                nop
  FFF018D7  03                nop
  FFF018D8  03                nop
  FFF018D9  03                nop
  FFF018DA  FD6E11            rotl    #1, r1
  FFF018DD  FDE123            bmgeu   #1, r3
  FFF018E0  7A03              bclr    #0, r3
  FFF018E2  C323              mov.b   r3, [r2]
  FFF018E4  03                nop
  FFF018E5  03                nop
  FFF018E6  03                nop
  FFF018E7  03                nop
  FFF018E8  03                nop
  FFF018E9  03                nop
  FFF018EA  03                nop
  FFF018EB  03                nop
  FFF018EC  03                nop
  FFF018ED  03                nop
  FFF018EE  7803              bset    #0, r3
  FFF018F0  C323              mov.b   r3, [r2]
  FFF018F2  03                nop
  FFF018F3  03                nop
  FFF018F4  03                nop
  FFF018F5  03                nop
  FFF018F6  03                nop
  FFF018F7  03                nop
  FFF018F8  03                nop
  FFF018F9  03                nop
  FFF018FA  FD6E11            rotl    #1, r1
  FFF018FD  FDE123            bmgeu   #1, r3
  FFF01900  7A03              bclr    #0, r3
  FFF01902  C323              mov.b   r3, [r2]
  FFF01904  03                nop
  FFF01905  03                nop
  FFF01906  03                nop
  FFF01907  03                nop
  FFF01908  03                nop
  FFF01909  03                nop
  FFF0190A  03                nop
  FFF0190B  03                nop
  FFF0190C  03                nop
  FFF0190D  03                nop
  FFF0190E  7803              bset    #0, r3
  FFF01910  C323              mov.b   r3, [r2]
  FFF01912  03                nop
  FFF01913  03                nop
  FFF01914  03                nop
  FFF01915  03                nop
  FFF01916  03                nop
  FFF01917  03                nop
  FFF01918  03                nop
  FFF01919  03                nop
  FFF0191A  FD6E11            rotl    #1, r1
  FFF0191D  FDE123            bmgeu   #1, r3
  FFF01920  7A03              bclr    #0, r3
  FFF01922  C323              mov.b   r3, [r2]
  FFF01924  03                nop
  FFF01925  03                nop
  FFF01926  03                nop
  FFF01927  03                nop
  FFF01928  03                nop
  FFF01929  03                nop
  FFF0192A  03                nop
  FFF0192B  03                nop
  FFF0192C  03                nop
  FFF0192D  03                nop
  FFF0192E  7803              bset    #0, r3
  FFF01930  C323              mov.b   r3, [r2]
  FFF01932  03                nop
  FFF01933  03                nop
  FFF01934  03                nop
  FFF01935  03                nop
  FFF01936  03                nop
  FFF01937  03                nop
  FFF01938  03                nop
  FFF01939  03                nop
  FFF0193A  FD6E11            rotl    #1, r1
  FFF0193D  FDE123            bmgeu   #1, r3
  FFF01940  7A03              bclr    #0, r3
  FFF01942  C323              mov.b   r3, [r2]
  FFF01944  03                nop
  FFF01945  03                nop
  FFF01946  03                nop
  FFF01947  03                nop
  FFF01948  03                nop
  FFF01949  03                nop
  FFF0194A  03                nop
  FFF0194B  03                nop
  FFF0194C  03                nop
  FFF0194D  03                nop
  FFF0194E  7803              bset    #0, r3
  FFF01950  C323              mov.b   r3, [r2]
  FFF01952  03                nop
  FFF01953  03                nop
  FFF01954  03                nop
  FFF01955  03                nop
  FFF01956  03                nop
  FFF01957  03                nop
  FFF01958  03                nop
  FFF01959  03                nop
  FFF0195A  FD6E11            rotl    #1, r1
  FFF0195D  FDE123            bmgeu   #1, r3
  FFF01960  7A03              bclr    #0, r3
  FFF01962  C323              mov.b   r3, [r2]
  FFF01964  03                nop
  FFF01965  03                nop
  FFF01966  03                nop
  FFF01967  03                nop
  FFF01968  03                nop
  FFF01969  03                nop
  FFF0196A  03                nop
  FFF0196B  03                nop
  FFF0196C  03                nop
  FFF0196D  03                nop
  FFF0196E  7803              bset    #0, r3
  FFF01970  C323              mov.b   r3, [r2]
  FFF01972  03                nop
  FFF01973  03                nop
  FFF01974  03                nop
  FFF01975  03                nop
  FFF01976  03                nop
  FFF01977  03                nop
  FFF01978  03                nop
  FFF01979  03                nop
  FFF0197A  FD6E11            rotl    #1, r1
  FFF0197D  FDE123            bmgeu   #1, r3
  FFF01980  7A03              bclr    #0, r3
  FFF01982  C323              mov.b   r3, [r2]
  FFF01984  03                nop
  FFF01985  03                nop
  FFF01986  03                nop
  FFF01987  03                nop
  FFF01988  03                nop
  FFF01989  03                nop
  FFF0198A  03                nop
  FFF0198B  03                nop
  FFF0198C  03                nop
  FFF0198D  03                nop
  FFF0198E  7803              bset    #0, r3
  FFF01990  C323              mov.b   r3, [r2]
  FFF01992  03                nop
  FFF01993  03                nop
  FFF01994  03                nop
  FFF01995  03                nop
  FFF01996  03                nop
  FFF01997  03                nop
  FFF01998  03                nop
  FFF01999  03                nop
  FFF0199A  FD6E11            rotl    #1, r1
  FFF0199D  FDE123            bmgeu   #1, r3
  FFF019A0  7A03              bclr    #0, r3
  FFF019A2  C323              mov.b   r3, [r2]
  FFF019A4  03                nop
  FFF019A5  03                nop
  FFF019A6  03                nop
  FFF019A7  03                nop
  FFF019A8  03                nop
  FFF019A9  03                nop
  FFF019AA  03                nop
  FFF019AB  03                nop
  FFF019AC  03                nop
  FFF019AD  03                nop
  FFF019AE  7803              bset    #0, r3
  FFF019B0  C323              mov.b   r3, [r2]
  FFF019B2  03                nop
  FFF019B3  03                nop
  FFF019B4  03                nop
  FFF019B5  03                nop
  FFF019B6  03                nop
  FFF019B7  03                nop
  FFF019B8  03                nop
  FFF019B9  03                nop
  FFF019BA  FD6E11            rotl    #1, r1
  FFF019BD  FDE123            bmgeu   #1, r3
  FFF019C0  7A03              bclr    #0, r3
  FFF019C2  C323              mov.b   r3, [r2]
  FFF019C4  03                nop
  FFF019C5  03                nop
  FFF019C6  03                nop
  FFF019C7  03                nop
  FFF019C8  03                nop
  FFF019C9  03                nop
  FFF019CA  03                nop
  FFF019CB  03                nop
  FFF019CC  03                nop
  FFF019CD  03                nop
  FFF019CE  7803              bset    #0, r3
  FFF019D0  C323              mov.b   r3, [r2]
  FFF019D2  03                nop
  FFF019D3  03                nop
  FFF019D4  03                nop
  FFF019D5  03                nop
  FFF019D6  03                nop
  FFF019D7  03                nop
  FFF019D8  03                nop
  FFF019D9  03                nop
  FFF019DA  FD6E11            rotl    #1, r1
  FFF019DD  FDE123            bmgeu   #1, r3
  FFF019E0  7A03              bclr    #0, r3
  FFF019E2  C323              mov.b   r3, [r2]
  FFF019E4  03                nop
  FFF019E5  03                nop
  FFF019E6  03                nop
  FFF019E7  03                nop
  FFF019E8  03                nop
  FFF019E9  03                nop
  FFF019EA  03                nop
  FFF019EB  03                nop
  FFF019EC  03                nop
  FFF019ED  03                nop
  FFF019EE  7803              bset    #0, r3
  FFF019F0  C323              mov.b   r3, [r2]
  FFF019F2  03                nop
  FFF019F3  03                nop
  FFF019F4  03                nop
  FFF019F5  03                nop
  FFF019F6  03                nop
  FFF019F7  03                nop
  FFF019F8  03                nop
  FFF019F9  03                nop
  FFF019FA  FD6E11            rotl    #1, r1
  FFF019FD  FDE123            bmgeu   #1, r3
  FFF01A00  7A03              bclr    #0, r3
  FFF01A02  C323              mov.b   r3, [r2]
  FFF01A04  03                nop
  FFF01A05  03                nop
  FFF01A06  03                nop
  FFF01A07  03                nop
  FFF01A08  03                nop
  FFF01A09  03                nop
  FFF01A0A  03                nop
  FFF01A0B  03                nop
  FFF01A0C  03                nop
  FFF01A0D  03                nop
  FFF01A0E  7803              bset    #0, r3
  FFF01A10  C323              mov.b   r3, [r2]
  FFF01A12  03                nop
  FFF01A13  03                nop
  FFF01A14  03                nop
  FFF01A15  03                nop
  FFF01A16  03                nop
  FFF01A17  03                nop
  FFF01A18  03                nop
  FFF01A19  03                nop
  FFF01A1A  FD6E11            rotl    #1, r1
  FFF01A1D  FDE123            bmgeu   #1, r3
  FFF01A20  7A03              bclr    #0, r3
  FFF01A22  C323              mov.b   r3, [r2]
  FFF01A24  03                nop
  FFF01A25  03                nop
  FFF01A26  03                nop
  FFF01A27  03                nop
  FFF01A28  03                nop
  FFF01A29  03                nop
  FFF01A2A  03                nop
  FFF01A2B  03                nop
  FFF01A2C  03                nop
  FFF01A2D  03                nop
  FFF01A2E  7803              bset    #0, r3
  FFF01A30  C323              mov.b   r3, [r2]
  FFF01A32  03                nop
  FFF01A33  03                nop
  FFF01A34  03                nop
  FFF01A35  03                nop
  FFF01A36  03                nop
  FFF01A37  03                nop
  FFF01A38  03                nop
  FFF01A39  03                nop
  FFF01A3A  FD6E11            rotl    #1, r1
  FFF01A3D  FDE123            bmgeu   #1, r3
  FFF01A40  7A03              bclr    #0, r3
  FFF01A42  C323              mov.b   r3, [r2]
  FFF01A44  03                nop
  FFF01A45  03                nop
  FFF01A46  03                nop
  FFF01A47  03                nop
  FFF01A48  03                nop
  FFF01A49  03                nop
  FFF01A4A  03                nop
  FFF01A4B  03                nop
  FFF01A4C  03                nop
  FFF01A4D  03                nop
  FFF01A4E  7803              bset    #0, r3
  FFF01A50  C323              mov.b   r3, [r2]
  FFF01A52  03                nop
  FFF01A53  03                nop
  FFF01A54  03                nop
  FFF01A55  03                nop
  FFF01A56  03                nop
  FFF01A57  03                nop
  FFF01A58  03                nop
  FFF01A59  03                nop
  FFF01A5A  FD6E11            rotl    #1, r1
  FFF01A5D  FDE123            bmgeu   #1, r3
  FFF01A60  7A03              bclr    #0, r3
  FFF01A62  C323              mov.b   r3, [r2]
  FFF01A64  03                nop
  FFF01A65  03                nop
  FFF01A66  03                nop
  FFF01A67  03                nop
  FFF01A68  03                nop
  FFF01A69  03                nop
  FFF01A6A  03                nop
  FFF01A6B  03                nop
  FFF01A6C  03                nop
  FFF01A6D  03                nop
  FFF01A6E  7803              bset    #0, r3
  FFF01A70  C323              mov.b   r3, [r2]
  FFF01A72  03                nop
  FFF01A73  03                nop
  FFF01A74  03                nop
  FFF01A75  03                nop
  FFF01A76  03                nop
  FFF01A77  03                nop
  FFF01A78  03                nop
  FFF01A79  03                nop
  FFF01A7A  FD6E11            rotl    #1, r1
  FFF01A7D  FDE123            bmgeu   #1, r3
  FFF01A80  7A03              bclr    #0, r3
  FFF01A82  C323              mov.b   r3, [r2]
  FFF01A84  03                nop
  FFF01A85  03                nop
  FFF01A86  03                nop
  FFF01A87  03                nop
  FFF01A88  03                nop
  FFF01A89  03                nop
  FFF01A8A  03                nop
  FFF01A8B  03                nop
  FFF01A8C  03                nop
  FFF01A8D  03                nop
  FFF01A8E  7803              bset    #0, r3
  FFF01A90  C323              mov.b   r3, [r2]
  FFF01A92  03                nop
  FFF01A93  03                nop
  FFF01A94  03                nop
  FFF01A95  03                nop
  FFF01A96  03                nop
  FFF01A97  03                nop
  FFF01A98  03                nop
  FFF01A99  03                nop
  FFF01A9A  FD6E11            rotl    #1, r1
  FFF01A9D  FDE123            bmgeu   #1, r3
  FFF01AA0  7A03              bclr    #0, r3
  FFF01AA2  C323              mov.b   r3, [r2]
  FFF01AA4  03                nop
  FFF01AA5  03                nop
  FFF01AA6  03                nop
  FFF01AA7  03                nop
  FFF01AA8  03                nop
  FFF01AA9  03                nop
  FFF01AAA  03                nop
  FFF01AAB  03                nop
  FFF01AAC  03                nop
  FFF01AAD  03                nop
  FFF01AAE  7803              bset    #0, r3
  FFF01AB0  C323              mov.b   r3, [r2]
  FFF01AB2  03                nop
  FFF01AB3  03                nop
  FFF01AB4  03                nop
  FFF01AB5  03                nop
  FFF01AB6  03                nop
  FFF01AB7  03                nop
  FFF01AB8  03                nop
  FFF01AB9  03                nop
  FFF01ABA  FD6E11            rotl    #1, r1
  FFF01ABD  FDE123            bmgeu   #1, r3
  FFF01AC0  7A03              bclr    #0, r3
  FFF01AC2  C323              mov.b   r3, [r2]
  FFF01AC4  03                nop
  FFF01AC5  03                nop
  FFF01AC6  03                nop
  FFF01AC7  03                nop
  FFF01AC8  03                nop
  FFF01AC9  03                nop
  FFF01ACA  03                nop
  FFF01ACB  03                nop
  FFF01ACC  03                nop
  FFF01ACD  03                nop
  FFF01ACE  7803              bset    #0, r3
  FFF01AD0  C323              mov.b   r3, [r2]
  FFF01AD2  03                nop
  FFF01AD3  03                nop
  FFF01AD4  03                nop
  FFF01AD5  03                nop
  FFF01AD6  03                nop
  FFF01AD7  03                nop
  FFF01AD8  03                nop
  FFF01AD9  03                nop
  FFF01ADA  FD6E11            rotl    #1, r1
  FFF01ADD  FDE123            bmgeu   #1, r3
  FFF01AE0  7A03              bclr    #0, r3
  FFF01AE2  C323              mov.b   r3, [r2]
  FFF01AE4  03                nop
  FFF01AE5  03                nop
  FFF01AE6  03                nop
  FFF01AE7  03                nop
  FFF01AE8  03                nop
  FFF01AE9  03                nop
  FFF01AEA  03                nop
  FFF01AEB  03                nop
  FFF01AEC  03                nop
  FFF01AED  03                nop
  FFF01AEE  7803              bset    #0, r3
  FFF01AF0  C323              mov.b   r3, [r2]
  FFF01AF2  03                nop
  FFF01AF3  03                nop
  FFF01AF4  03                nop
  FFF01AF5  03                nop
  FFF01AF6  03                nop
  FFF01AF7  03                nop
  FFF01AF8  03                nop
  FFF01AF9  03                nop
  FFF01AFA  FD6E11            rotl    #1, r1
  FFF01AFD  FDE123            bmgeu   #1, r3
  FFF01B00  7A03              bclr    #0, r3
  FFF01B02  C323              mov.b   r3, [r2]
  FFF01B04  03                nop
  FFF01B05  03                nop
  FFF01B06  03                nop
  FFF01B07  03                nop
  FFF01B08  03                nop
  FFF01B09  03                nop
  FFF01B0A  03                nop
  FFF01B0B  03                nop
  FFF01B0C  03                nop
  FFF01B0D  03                nop
  FFF01B0E  7803              bset    #0, r3
  FFF01B10  C323              mov.b   r3, [r2]
  FFF01B12  03                nop
  FFF01B13  03                nop
  FFF01B14  03                nop
  FFF01B15  03                nop
  FFF01B16  03                nop
  FFF01B17  03                nop
  FFF01B18  03                nop
  FFF01B19  03                nop
  FFF01B1A  FD6E11            rotl    #1, r1
  FFF01B1D  FDE123            bmgeu   #1, r3
  FFF01B20  7A03              bclr    #0, r3
  FFF01B22  C323              mov.b   r3, [r2]
  FFF01B24  03                nop
  FFF01B25  03                nop
  FFF01B26  03                nop
  FFF01B27  03                nop
  FFF01B28  03                nop
  FFF01B29  03                nop
  FFF01B2A  03                nop
  FFF01B2B  03                nop
  FFF01B2C  03                nop
  FFF01B2D  03                nop
  FFF01B2E  7803              bset    #0, r3
  FFF01B30  C323              mov.b   r3, [r2]
  FFF01B32  03                nop
  FFF01B33  03                nop
  FFF01B34  03                nop
  FFF01B35  03                nop
  FFF01B36  03                nop
  FFF01B37  03                nop
  FFF01B38  03                nop
  FFF01B39  03                nop
  FFF01B3A  FD6E11            rotl    #1, r1
  FFF01B3D  FDE123            bmgeu   #1, r3
  FFF01B40  7A03              bclr    #0, r3
  FFF01B42  C323              mov.b   r3, [r2]
  FFF01B44  03                nop
  FFF01B45  03                nop
  FFF01B46  03                nop
  FFF01B47  03                nop
  FFF01B48  03                nop
  FFF01B49  03                nop
  FFF01B4A  03                nop
  FFF01B4B  03                nop
  FFF01B4C  03                nop
  FFF01B4D  03                nop
  FFF01B4E  7803              bset    #0, r3
  FFF01B50  C323              mov.b   r3, [r2]
  FFF01B52  03                nop
  FFF01B53  03                nop
  FFF01B54  03                nop
  FFF01B55  03                nop
  FFF01B56  03                nop
  FFF01B57  03                nop
  FFF01B58  03                nop
  FFF01B59  03                nop
  FFF01B5A  FD6E11            rotl    #1, r1
  FFF01B5D  FDE123            bmgeu   #1, r3
  FFF01B60  7A03              bclr    #0, r3
  FFF01B62  C323              mov.b   r3, [r2]
  FFF01B64  03                nop
  FFF01B65  03                nop
  FFF01B66  03                nop
  FFF01B67  03                nop
  FFF01B68  03                nop
  FFF01B69  03                nop
  FFF01B6A  03                nop
  FFF01B6B  03                nop
  FFF01B6C  03                nop
  FFF01B6D  03                nop
  FFF01B6E  7803              bset    #0, r3
  FFF01B70  C323              mov.b   r3, [r2]
  FFF01B72  03                nop
  FFF01B73  03                nop
  FFF01B74  03                nop
  FFF01B75  03                nop
  FFF01B76  03                nop
  FFF01B77  03                nop
  FFF01B78  03                nop
  FFF01B79  03                nop
  FFF01B7A  FD6E11            rotl    #1, r1
  FFF01B7D  FDE123            bmgeu   #1, r3
  FFF01B80  7A03              bclr    #0, r3
  FFF01B82  C323              mov.b   r3, [r2]
  FFF01B84  03                nop
  FFF01B85  03                nop
  FFF01B86  03                nop
  FFF01B87  03                nop
  FFF01B88  03                nop
  FFF01B89  03                nop
  FFF01B8A  03                nop
  FFF01B8B  03                nop
  FFF01B8C  03                nop
  FFF01B8D  03                nop
  FFF01B8E  7803              bset    #0, r3
  FFF01B90  C323              mov.b   r3, [r2]
  FFF01B92  03                nop
  FFF01B93  03                nop
  FFF01B94  03                nop
  FFF01B95  03                nop
  FFF01B96  03                nop
  FFF01B97  03                nop
  FFF01B98  03                nop
  FFF01B99  03                nop
  FFF01B9A  FD6E11            rotl    #1, r1
  FFF01B9D  FDE123            bmgeu   #1, r3
  FFF01BA0  7A03              bclr    #0, r3
  FFF01BA2  C323              mov.b   r3, [r2]
  FFF01BA4  03                nop
  FFF01BA5  03                nop
  FFF01BA6  03                nop
  FFF01BA7  03                nop
  FFF01BA8  03                nop
  FFF01BA9  03                nop
  FFF01BAA  03                nop
  FFF01BAB  03                nop
  FFF01BAC  03                nop
  FFF01BAD  03                nop
  FFF01BAE  7803              bset    #0, r3
  FFF01BB0  C323              mov.b   r3, [r2]
  FFF01BB2  03                nop
  FFF01BB3  03                nop
  FFF01BB4  03                nop
  FFF01BB5  03                nop
  FFF01BB6  03                nop
  FFF01BB7  03                nop
  FFF01BB8  03                nop
  FFF01BB9  03                nop
  FFF01BBA  FD6E11            rotl    #1, r1
  FFF01BBD  FDE123            bmgeu   #1, r3
  FFF01BC0  7A03              bclr    #0, r3
  FFF01BC2  C323              mov.b   r3, [r2]
  FFF01BC4  03                nop
  FFF01BC5  03                nop
  FFF01BC6  03                nop
  FFF01BC7  03                nop
  FFF01BC8  03                nop
  FFF01BC9  03                nop
  FFF01BCA  03                nop
  FFF01BCB  03                nop
  FFF01BCC  03                nop
  FFF01BCD  03                nop
  FFF01BCE  7803              bset    #0, r3
  FFF01BD0  C323              mov.b   r3, [r2]
  FFF01BD2  03                nop
  FFF01BD3  03                nop
  FFF01BD4  03                nop
  FFF01BD5  03                nop
  FFF01BD6  03                nop
  FFF01BD7  03                nop
  FFF01BD8  03                nop
  FFF01BD9  03                nop
  FFF01BDA  6F23              popm    r2-r3
  FFF01BDC  02                rts
