package ipms.vo;

/**
 * @author Administrator
 *
 */
public class IpDataVO {

	private String 	ipAddress;
	private String	ipGroup;
	private String	buildingName;
	private int		story;
	private String 	roomNumber;
	private String 	userName;
	private String	telephone;
	private String	crDate;
	private String	chDate;
	private int		totalRows;
	private int		rn;

	/**
	 * 
	 */
	public IpDataVO() {
		setIpAddress("");
		setIpGroup("");
		setBuildingName("");
		setStory(0);
		setRoomNumber("");
		setUserName("");
		setTelephone("");
		setCrDate("");
		setChDate("");
		setTotalRows(0);
		setRn(0);
	}
	
	/**
	 * @param ipAddress
	 * @param ipGroup
	 * @param buildingName
	 * @param story
	 * @param roomNumber
	 * @param userName
	 * @param telephone
	 * @param crDate
	 * @param chDate
	 */
	public IpDataVO(String ipAddress, String ipGroup, String buildingName,
					int story, String roomNumber, String userName, String telephone,
					String crDate, String chDate, int totalRows, int rn) {
		this.ipAddress = ipAddress;
		this.ipGroup = ipGroup;
		this.buildingName = buildingName;
		this.story = story;
		this.roomNumber = roomNumber;
		this.userName = userName;
		this.telephone = telephone;
		this.crDate = crDate;
		this.chDate = chDate;
		this.totalRows = totalRows;
		this.rn = rn;
	}

	/**
	 * @return ipAddress
	 */
	public String getIpAddress() {
		return ipAddress;
	}

	/**
	 * @param ipAddress
	 */
	public IpDataVO setIpAddress(String ipAddress) {
		this.ipAddress = ipAddress;
		return this;
	}

	/**
	 * @return ipGroup
	 */
	public String getIpGroup() {
		return ipGroup;
	}

	/**
	 * @param ipGroup
	 */
	public IpDataVO setIpGroup(String ipGroup) {
		this.ipGroup = ipGroup;
		return this;
	}

	/**
	 * @return buildingName
	 */
	public String getBuildingName() {
		return buildingName;
	}

	/**
	 * @param buildingName
	 */
	public IpDataVO setBuildingName(String buildingName) {
		this.buildingName = buildingName;
		return this;	
	}

	/**
	 * @return story
	 */
	public int getStory() {
		return story;
	}

	/**
	 * @param story
	 */
	public IpDataVO setStory(int story) {
		this.story = story;
		return this;
	}

	/**
	 * @return roomNumber
	 */
	public String getRoomNumber() {
		return roomNumber;
	}

	/**
	 * @param roomNumber
	 */
	public IpDataVO setRoomNumber(String roomNumber) {
		this.roomNumber = roomNumber;
		return this;
	}

	/**
	 * @return userName
	 */
	public String getUserName() {
		return userName;
	}

	/**
	 * @param userName
	 */
	public IpDataVO setUserName(String userName) {
		this.userName = userName;
		return this;
	}

	/**
	 * @return telephone
	 */
	public String getTelephone() {
		return telephone;
	}

	/**
	 * @param telephone
	 */
	public IpDataVO setTelephone(String telephone) {
		this.telephone = telephone;
		return this;
	}
	
	/**
	 * @return crDate
	 */
	public String getCrDate() {
		return crDate;
	}

	/**
	 * @param crDate
	 */
	public IpDataVO setCrDate(String crDate) {
		this.crDate = crDate;
		return this;
	}

	/**
	 * @return chDate
	 */
	public String getChDate() {
		return chDate;
	}

	/**
	 * @param chDate
	 */
	public IpDataVO setChDate(String chDate) {
		this.chDate = chDate;
		return this;
	}

	/**
	 * @return totalRows
	 */
	public int getTotalRows() {
		return totalRows;
	}

	/**
	 * @param totalRows
	 */
	public IpDataVO setTotalRows(int totalRows) {
		this.totalRows = totalRows;
		return this;
	}
	
	/**
	 * @return rn
	 */
	public int getRn() {
		return rn;
	}

	/**
	 * @param rn
	 */
	public IpDataVO setRn(int rn) {
		this.rn = rn;
		return this;
	}

	public String toString() {
		return "{ \"ipAddress\":\"" + ipAddress + "\", \"ipGroup\":\"" + ipGroup
				+ "\", \"buildingName\":\"" + buildingName + "\", \"story\":\""
				+ story + "\", \"roomNumber\":\"" + roomNumber + "\", \"userName\":\""
				+ userName + "\", \"telephone\":\"" + telephone + "\", \"crDate\":\""
				+ crDate + "\", \"chDate\":\"" + chDate + "\" }";
	}
}